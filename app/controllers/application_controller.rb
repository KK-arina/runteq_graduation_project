# app/controllers/application_controller.rb
#
# ============================================================
# 【このファイルの役割】
# ApplicationController は全コントローラーの親クラスです。
# ここに定義したメソッドはアプリ全体で共有されます。
# helper_method に登録したメソッドはビュー(ERBファイル)からも呼び出せます。
#
# ============================================================
# Issue #28: セキュリティ対策の実装状況まとめ
# ============================================================
#
# 【1. CSRF対策】
#   Rails の ActionController::Base を継承すると、
#   CSRF保護が自動的に有効になる。
#   具体的には:
#   - フォーム送信時に authenticity_token（ランダムなトークン）を埋め込む
#   - サーバーはトークンを検証し、不正なリクエストを 422 で拒否する
#   - application.html.erb の csrf_meta_tags がそのトークンを HTML に出力している
#   - SessionsController#create / #destroy で reset_session を呼んでいるため、
#     ログイン時にセッション固定攻撃も防いでいる
#
# 【2. SQLインジェクション対策】
#   Active Record のクエリメソッド（where, find, find_by など）は
#   内部でプレースホルダー（? や :name）を使ってSQLを組み立てるため、
#   ユーザー入力が SQL として実行されることはない。
#   生 SQL（connection.execute）や SQL の断片を使う場所（退会処理・管理画面の集計など）でも、
#   sanitize_sql_array や ? のプレースホルダーで値を埋め込み、ユーザー入力を SQL に直接つなげない。
#
# 【3. XSS対策（クロスサイトスクリプティング）】
#   Rails の ERB テンプレートは <%= %> で出力する文字列を
#   自動的に HTML エスケープする。
#   例: <script>alert('XSS')</script> → &lt;script&gt;...&lt;/script&gt;
#   raw() や html_safe を意図的に使わない限り、XSSは発生しない。
#   なお X-XSS-Protection ヘッダーは、古いブラウザの機能が逆に悪用されるおそれがあるため、
#   production.rb で "0"（無効）にしている。代わりに Content Security Policy でも防いでいる。
#
# 【4. Strong Parameters】
#   各コントローラーで params.require().permit() を使い、
#   許可するパラメータを明示的に指定している（ホワイトリスト方式）。
#   これにより、攻撃者が意図しないカラム（admin: true など）を
#   フォームから書き換えることを防いでいる。
#
# 【5. セッション管理】
#   - config/application.rb で Cookie のセキュリティ設定を明示化
#     (secure, httponly, same_site: :lax。expire_after なし = ブラウザを閉じると消える)
#   - ログイン時: reset_session でセッション固定攻撃を防止（concerns/remember_login.rb の log_in）
#   - ログアウト時: reset_session でセッションデータを完全消去（同 log_out）
#   - current_user は session[:user_id] から取得（JWT等は使わない）
#   - ログイン保持（remember me）追加:
#       「ログインしたままにする」でログインした端末だけ、暗号化 Cookie のトークンで
#       セッションが切れたあとも自動ログインする（30日・使うたびに延長・最長180日）。
#       DB にはトークンの SHA-256 値だけを保存する（concerns/remember_login.rb）。
#       自動ログイン時も reset_session でセッション固定攻撃を防止する。
#   - session[:auth_version] と users.auth_version を比べ、
#     すべての端末からのログアウト・パスワードリセット・退会のあとに
#     古いセッションを無効にする
# ============================================================

class ApplicationController < ActionController::Base
  # ============================================================
  # ログイン保持追加: ログイン・ログアウト・自動ログインの共通処理を読み込む
  # ============================================================
  #
  # include RememberLogin:
  #   app/controllers/concerns/remember_login.rb のメソッド
  #   （log_in / log_out / user_from_session / user_from_remember_cookie など）を
  #   すべてのコントローラーで使えるようにする。
  include RememberLogin

  # ============================================================
  # セキュリティ設定
  # ============================================================

  # allow_browser versions: :modern
  #   古いブラウザ（セキュリティアップデートが止まったもの）からの
  #   アクセスをブロックする Rails 7.1 以降の機能。
  #   モダンブラウザのみを許可することで、
  #   古いブラウザの脆弱性を突いた攻撃リスクを低減する。
  allow_browser versions: :modern

  # F-3 追加: 未同意ユーザーのサービス利用を全面的に防ぐセーフティガード
  #
  # 【なぜ before_action として全コントローラーに適用するのか】
  #   OAuthログイン後に /terms_agreement を経由せず直接URLを叩いて
  #   ダッシュボード等にアクセスするのを防ぐため。法規上、同意なしの利用は認めてはいけない。
  before_action :redirect_to_terms_agreement_if_needed

  # 管理画面追加: ログイン中のユーザーが画面を開いたら、最終利用日時を1日1回だけ記録する
  #   中身は app/controllers/concerns/last_active_tracking.rb。
  #   上の利用規約の確認より後に実行したいので、この位置で include している。
  include LastActiveTracking

  # ============================================================
  # Issue #27: カスタムエラーハンドリングの設定
  # ============================================================
  # rescue_from: 指定した例外が発生したときに呼び出すメソッドを登録する。
  # 例外がコントローラー内のどこで発生しても、ここで一括して捕まえることができる。
  #
  # 【登録する順番が大切（2026-12-06 の本番の不具合で修正）】
  #   rescue_from は「あとから登録したもの」から順に調べられる。
  #   以前は StandardError（すべての例外の親）を最後に登録していたため、本番では
  #   RecordNotFound（404）や CSRF トークンの不一致（422）まで先に捕まり、500 になっていた。
  #   いちばん大まかな StandardError を最初に登録し、細かい例外をあとに登録する。

  # 予期しないエラーを 500 の画面にするか（本番だけ true）
  #   class_attribute にすると、テストの中だけ true にして本番と同じ動きを確かめられる。
  class_attribute :rescue_unexpected_errors, instance_accessor: false, default: Rails.env.production?

  # 「古い画面からの送信だった」と JavaScript に知らせるレスポンスヘッダーの名前
  STALE_PAGE_HEADER = "X-Stale-Page".freeze

  # StandardError: 予期しないエラー全般。
  #   全環境で登録するが、本番以外では render_500 の中で投げ直す（開発画面・テストで見えるように）。
  rescue_from StandardError, with: :render_500

  # ActiveRecord::RecordNotFound:
  #   find(id) で該当レコードがDBに存在しない場合に Rails が発生させる例外。
  #   例: /habits/99999 にアクセスしたが id=99999 の習慣が存在しない場合。
  rescue_from ActiveRecord::RecordNotFound, with: :render_404

  # ActionController::InvalidAuthenticityToken:
  #   CSRFトークンが一致しないときに発生する例外（多くは「古い画面からの送信」）。
  rescue_from ActionController::InvalidAuthenticityToken, with: :handle_stale_csrf_token

  # ============================================================
  # ヘルパーメソッドの登録
  # ============================================================
  # helper_method に登録すると、ビュー(ERBファイル)でも
  # このメソッドを呼び出せるようになります。
  helper_method :current_user, :logged_in?, :locked?

  # ============================================================
  # Private メソッド（コントローラー内部でのみ使用）
  # ============================================================
  private

  # ----------------------------------------------------------
  # current_user（ログイン保持対応で変更）
  # ----------------------------------------------------------
  # 現在ログイン中のユーザーを取得して返します。
  #
  # 【取得の順番】
  #   ① user_from_session:
  #        セッションの user_id からユーザーを取得する（通常はここで決まる）。
  #        退会済み・世代番号（auth_version）不一致の場合はログアウト扱いにする。
  #   ② user_from_remember_cookie:
  #        ①で見つからなかったときだけ、ログイン保持の Cookie で自動ログインする。
  #        Cookie がない人は DB にアクセスせずに終わる。
  #   どちらも concerns/remember_login.rb に定義している。
  #
  # 【defined?(@current_user) でメモ化する理由】
  #   以前の ||= は、結果が nil（未ログイン）のときに覚えておけないため、
  #   同じリクエスト内で呼ばれるたびに処理をやり直してしまう。
  #   ログイン保持の確認まで毎回走らないよう、
  #   「nil だった」という結果も含めて1リクエスト1回だけ実行する。
  #
  # 【セキュリティ上の意味】
  # session[:user_id] は Rails が暗号化した Cookie から取得する。
  # 攻撃者が Cookie を改ざんしても、復号に失敗するため user_id を
  # 書き換えることはできない（Rails の暗号化セッションの恩恵）。
  # ログイン保持の Cookie も同じく暗号化しており、改ざんされたものは使われない。
  def current_user
    return @current_user if defined?(@current_user)

    @current_user = user_from_session || user_from_remember_cookie
  end

  # ----------------------------------------------------------
  # logged_in?
  # ----------------------------------------------------------
  # ログイン済みかどうかを true/false で返します。
  def logged_in?
    current_user.present?
  end

  # ----------------------------------------------------------
  # require_login（E-4 変更: redirect_to パラメータ対応を追加）
  # ----------------------------------------------------------
  # ログインしていないユーザーをログインページへリダイレクトします。
  #
  # 【E-4 変更内容】
  #   未ログインユーザーがアクセスしようとしたパス（request.fullpath）を
  #   クエリパラメータ redirect_to として /login に付与する。
  #   例: /weekly_reflections/new にアクセス
  #       → /login?redirect_to=%2Fweekly_reflections%2Fnew にリダイレクト
  #
  # 【なぜ request.fullpath を使うのか】
  #   request.fullpath は現在アクセスしようとしているパスとクエリ文字列を
  #   すべて含む文字列を返す。
  #   例: "/weekly_reflections/new" や "/tasks?tab=must" など。
  #
  # 【なぜ safe_redirect_path? チェックが必要なのか（オープンリダイレクト防止）】
  #   redirect_to パラメータは URL に含まれるため、攻撃者が
  #   /login?redirect_to=http://evil.com のように外部URLを指定できてしまう。
  #   ログイン後に外部の悪意あるサイトへ飛ばされる「オープンリダイレクト攻撃」を防ぐため、
  #   必ず「自アプリ内のパスかどうか」を検証してから遷移する。
  #
  # 【D-7 追加: 初回ログインユーザーをオンボーディングへリダイレクト】
  #   ログイン済みかつ first_login_at が NULL のユーザーを
  #   オンボーディングページへリダイレクトする処理は変更なし。
  def require_login
    unless logged_in?
      flash[:alert] = "ログインしてください"

      # ── E-4 追加: アクセスしようとしたパスをクエリパラメータとして付与する ──
      #
      # login_path(redirect_to: request.fullpath):
      #   Rails のルーティングヘルパーにキーワード引数を渡すと、
      #   自動的にクエリパラメータとして URL に追加してくれる。
      #   結果: "/login?redirect_to=%2Fweekly_reflections%2Fnew"
      #   (%2F は / を URL エンコードしたもの。Rails が自動で行う)
      redirect_to login_path(redirect_to: request.fullpath)
      return
    end

    # D-7 追加: 初回ログインユーザーをオンボーディングへリダイレクトする
    redirect_to_onboarding_if_needed
  end

  # ============================================================
  # PDCA強制ロック判定
  # ============================================================

  # locked?
  #   月曜AM4:00以降かつ前週の振り返りが未完了の場合に true を返す。
  #
  # 【最終的なSQLの流れ】
  #   1. SELECT 1 FROM weekly_reflections WHERE user_id=? AND week_start_date=? LIMIT 1
  #      → 前週レコードの存在確認（EXISTS）
  #   2. SELECT 1 FROM weekly_reflections WHERE user_id=? AND week_start_date=?
  #      AND completed_at IS NOT NULL LIMIT 1
  #      → 完了済みかの確認（EXISTS）
  #   両方とも SELECT 1 なのでレコードをメモリにロードしない（高速）
  def locked?
    return false unless logged_in?

    now = Time.current
    this_monday_4am = Date.current
                          .beginning_of_week(:monday)
                          .in_time_zone
                          .change(hour: 4, min: 0, sec: 0)
    return false if now < this_monday_4am

    last_week_start = HabitRecord.today_for_record
                                 .beginning_of_week(:monday) - 1.week

    last_week_exists = current_user.weekly_reflections
                                   .for_week(last_week_start)
                                   .exists?
    return false unless last_week_exists

    last_week_completed = current_user.weekly_reflections
                                      .for_week(last_week_start)
                                      .completed
                                      .exists?
    !last_week_completed
  end

  # ----------------------------------------------------------
  # require_unlocked
  # ----------------------------------------------------------
  # before_action として使用します。
  # ロック中は create / destroy などの書き込み操作を禁止します。
  def require_unlocked
    return unless locked?

    respond_to do |format|
      format.html do
        flash[:alert] = "先週の振り返りが未完了のため、この操作はできません。先に振り返りを完了してください。"
        redirect_back fallback_location: habits_path
      end
      format.turbo_stream { head :locked }
      format.json { render json: { error: "locked" }, status: :locked }
    end
  end

  # ----------------------------------------------------------
  # require_unlocked_unless_onboarding（H-5追加）
  # ----------------------------------------------------------
  # オンボーディング中（first_login_at が nil）のユーザーには
  # PDCAロックを適用しない。
  def require_unlocked_unless_onboarding
    return if params[:from_onboarding] == "true" && current_user&.first_login_at.nil?
    require_unlocked
  end

  # ============================================================
  # ai_limit_exceeded?（D-6 新規追加）
  # ============================================================
  #
  # 【役割】
  #   現在ログイン中のユーザーが AI 分析の月次上限に達しているかを返す。
  #
  # 【戻り値】
  #   true  : 上限に達している（今月はこれ以上 AI 分析できない）
  #   false : まだ余裕がある or user_setting が存在しない（安全側に倒す）
  def ai_limit_exceeded?
    # current_user&.user_setting:
    #   &. は Safe Navigation Operator（ぼっち演算子）。
    #   current_user が nil（未ログイン）の場合、user_setting を呼ばずに nil を返す。
    return false unless current_user&.user_setting

    current_user.user_setting.ai_analysis_count >= current_user.user_setting.ai_analysis_monthly_limit
  end
  helper_method :ai_limit_exceeded?

  # ============================================================
  # D-10 追加: AI API レート制限（連打防止）
  # ============================================================
  def throttle_ai_request
    return unless current_user

    setting = current_user.user_setting
    return unless setting

    if setting.ai_recently_requested?
      flash[:notice] = I18n.t("ai_throttle.too_soon")
      redirect_back fallback_location: root_path
      return
    end

    if current_user.user_purposes.where(analysis_state: [ :pending, :analyzing ]).exists?
      flash[:notice] = I18n.t("ai_throttle.already_processing")
      redirect_back fallback_location: root_path
      return
    end

    # ── 連打防止の時刻を記録する前に、元の値を覚えておく ─────────────
    #
    # 【なぜ元の値を覚えておくのか】
    #   この before_action は、保存の「前」に動く。
    #   入力が足りなくて保存できなかったときや、AI の月の上限で止まったときは、
    #   AI に何も送っていないのに「1分待ってください」と止められてしまう。
    #   そこで、AI に送らなかったときは release_ai_request_throttle! で元の値に戻せるようにする。
    #
    # 【なぜ「保存に成功してから記録する」にしないのか】
    #   ほぼ同時に2回送信されたとき、先に記録しておかないと両方とも通ってしまい、
    #   AI のジョブが2つ動くおそれがあるため。連打防止の役目はそのまま残す。
    @ai_request_throttle_previous_at = setting.last_ai_requested_at
    @ai_request_throttle_touched     = true
    setting.touch_ai_requested_at!
  end

  # ============================================================
  # 連打防止の時刻を元に戻す（AI に送らなかったときに呼ぶ）
  # ============================================================
  #
  # 【呼ぶ場所】
  #   before_action :throttle_ai_request を使っているアクションの中で、
  #   保存に失敗したときなど「AI のジョブを入れなかった」ときに呼ぶ。
  #
  # 【このリクエストで記録していないときは何もしない】
  #   @ai_request_throttle_touched が true のときだけ戻す。
  #   ほかのリクエストが記録した時刻を、うっかり消さないようにするため。
  def release_ai_request_throttle!
    return unless @ai_request_throttle_touched

    current_user.user_setting&.restore_ai_requested_at!(@ai_request_throttle_previous_at)
    @ai_request_throttle_touched = false
  end

  # ============================================================
  # Issue #27: カスタムエラーページ表示メソッド
  # ============================================================

  def render_404(exception = nil)
    Rails.logger.info "404 Not Found: #{exception&.message}"
    render_error_page("errors/not_found", :not_found)
  end

  # ============================================================
  # F-5 追加: 429 Too Many Requests カスタムエラーページ
  # ============================================================
  #
  # 【なぜ rack-attack の throttled_responder と別に render_429 が必要なのか】
  #   rack-attack の throttled_responder は Rack レベルで動作するため
  #   Turbo Stream・JSON フォーマットには対応できない。
  #   Rails コントローラー内から 429 を返したい場面（将来の API 拡張など）のために
  #   ApplicationController にも render_429 を用意しておく。
  def render_429(exception = nil)
    Rails.logger.warn "429 Too Many Requests: #{exception&.message}"
    render_error_page("errors/too_many_requests", :too_many_requests)
  end

  def render_422(exception = nil)
    Rails.logger.warn "422 Unprocessable Entity: #{exception&.message}"
    render_error_page("errors/unprocessable", :unprocessable_entity)
  end

  # ============================================================
  # 古い画面からの送信（CSRF トークンの不一致）への対応
  # ============================================================
  #
  # 【起きていたこと（2026-12-06 の本番）】
  #   ほかのタブでログインし直すと、セッションが作り直され、CSRF トークンも新しくなる。
  #   前から開いていた画面には古いトークンが残るため、そこで習慣にチェックすると
  #   InvalidAuthenticityToken になる。以前は StandardError の処理に先に捕まって 500 になり、
  #   画面には何も表示されなかった。
  #
  # 【対応（CSRF の検証そのものは外さない）】
  #   保存は一切せず、「もう一度操作してください」と案内する。
  #   ・画面のフォーム（Accept に text/html を含む）:
  #       元の画面へ 303 で戻す。戻った画面は新しいトークンで描き直される。
  #   ・JavaScript の fetch（Turbo Stream・JSON など）:
  #       422 と X-Stale-Page: true のヘッダーを返す。JavaScript はこのヘッダーを見て
  #       画面を読み込み直す。案内は flash に入れておき、読み込み直した画面に表示する。
  #   ログイン・ログアウトは SessionsController が自分の rescue_from で別に処理している。
  #
  # 【request.format.html? ではなく request.accepts を見る理由】
  #   Turbo のフォーム送信は Accept の先頭が Turbo Stream のため、format は turbo_stream になる。
  #   画面の移動として扱えるか（text/html も受け取れるか）は、Accept の一覧で確かめる。
  def handle_stale_csrf_token(_exception)
    # ログには事実だけを残す（トークンの値は出さない）
    Rails.logger.info "[CSRF] トークンが一致しないため、保存せずに案内しました: #{controller_name}##{action_name}"

    # logged_in? は、ログイン保持の Cookie で自動ログイン（reset_session）することがある。
    # flash が消えないよう、flash を入れる前に戻り先を決めておく。
    fallback_path = logged_in? ? dashboard_path : root_path

    flash[:warning] = t("stale_page.retry")

    if request.accepts.include?(Mime[:html])
      # redirect_back_or_to: Referer が自分のサイトならそこへ、違えば fallback_path へ戻す
      redirect_back_or_to fallback_path, status: :see_other
    else
      response.set_header(STALE_PAGE_HEADER, "true")
      render_error_page("errors/unprocessable", :unprocessable_entity)
    end
  end

  # ----------------------------------------------------------
  # handle_unexpected_error?
  # ----------------------------------------------------------
  # render_500 で「予期しないエラー」として処理するかを返す。
  #   ・本番の設定（rescue_unexpected_errors が true）でなければ false
  #   ・Rails が 4xx として扱う例外（ParameterMissing → 400 など）は false
  # ActionDispatch::ExceptionWrapper.status_code_for_exception:
  #   Rails が例外ごとに決めている HTTP ステータス（config.action_dispatch.rescue_responses）を返す。
  def handle_unexpected_error?(exception)
    return false unless self.class.rescue_unexpected_errors

    ActionDispatch::ExceptionWrapper.status_code_for_exception(exception.class.name) >= 500
  end

  def render_500(exception = nil)
    # ── 本番以外・Rails が 4xx とする例外は、ここで処理せず投げ直す ──────────
    #
    # 【なぜ投げ直すのか】
    #   rescue_from StandardError は、登録の順番を正しくするため全環境で登録している。
    #   開発・テストでは今までどおり、Rails の詳しいエラー画面やテストの失敗として見えるようにする。
    #   本番でも、パラメーター不足（400）など「利用者側の問題」の例外は Rails の標準の処理
    #   （public/400.html など）に任せる。こうしないと 500 になり、Sentry にも届いてしまう。
    raise exception if exception && !handle_unexpected_error?(exception)

    # 元々あった Rails 標準ログへの出力（直近5行のバックトレースでログ肥大を防ぐ）
    Rails.logger.error "500 Internal Server Error: #{exception&.message}"
    Rails.logger.error exception&.backtrace&.first(5)&.join("\n")

    # ── [★最重要] Issue #I-5: 本番の予期しない例外を Sentry へ明示送信する ──
    #
    # 【なぜここで明示的な capture が必須なのか（不具合回避の肝）】
    #   本番環境では本クラス上部の `rescue_from StandardError, with: :render_500` が
    #   あらゆる予期せぬ例外を先回りで捕捉する。ユーザーには綺麗な500画面が出るが、
    #   例外がここで「処理済み」となり Rack 最外殻まで伝播しないため、
    #   sentry-rails の自動捕捉ミドルウェアが一切反応しない。
    #   → 手動で capture しないと「本番でエラーが出ても Sentry に届かない」状態になる。
    #     これを防いで完了条件を確実に満たすため、ここで明示送信する。
    #
    # 【なぜ defined?(Sentry) ではなく Sentry.initialized? を使うのか】
    #   gem 導入後は Sentry 定数が常に存在するため defined? は常に真になり判定にならない。
    #   Sentry.initialized? は「Sentry が実際に初期化されて有効か」を返すため、
    #   本番（初期化済み）でのみ true になり、dev/test では no-op 呼び出しすら発生させず
    #   確実にスキップできる。意図が明確で安全。
    #
    # 【with_scope / set_user(id:) / set_tags の意味】
    #   send_default_pii = false によりメール等の個人情報は送らないが、
    #   「特定の1名」か「全員」かを判別するため匿名の current_user.id のみを付与する。
    #   set_tags で「この通知は render_500 経由の手動捕捉」と印を付け、
    #   Sentry 画面で自動捕捉と区別・検索しやすくする。
    #   with_scope でこの1件のイベントだけにスコープを限定し、他処理を汚染しない。
    if Sentry.initialized? && exception
      Sentry.with_scope do |scope|
        scope.set_user(id: current_user.id) if current_user
        scope.set_tags(source: "application_controller#render_500")
        Sentry.capture_exception(exception)
      end
    end
    # ──────────────────────────────────────────────────────────────────────────

    # 元々あったエラー専用画面（500）のレンダリング処理
    render_error_page("errors/internal_server_error", :internal_server_error)
  end

  # render_error_page（共通ヘルパー）
  def render_error_page(template, status)
    # 【return if performed? の理由】
    #   すでにレスポンスを返し終わっている（render や head を実行済み）のに、
    #   もう一度返そうとすると DoubleRenderError（500エラー）になる。
    #   例外処理の流れでこのメソッドが2回呼ばれても、2回目は何もしないようにする。
    return if performed?

    respond_to do |format|
      format.turbo_stream { head status }
      format.html { render template: template, layout: "application", status: status }
      format.json { render json: { error: status.to_s }, status: status }
      # 【content_type: "text/plain" を付ける理由】
      #   存在しない .js の URL では、何も指定しないとレスポンスの種類が
      #   text/javascript（JavaScript）になる。
      #   Rails の CSRF 対策は「JavaScript のレスポンスを、ほかのサイトから読み込まれる」ことを防ぐため、
      #   これを InvalidCrossOriginRequest（例外）として止め、結果として 500 エラーになっていた。
      #   中身のない「ただの文字」（text/plain）として返せば、この判定に引っかからない。
      format.any { head status, content_type: "text/plain" }
    end
  end

  # ----------------------------------------------------------
  # redirect_to_onboarding_if_needed（D-7 追加）
  # ----------------------------------------------------------
  # 【役割】
  #   first_login_at が NULL のログイン済みユーザーを
  #   オンボーディングページ（5/5 PMVV入力）へリダイレクトする。
  #
  # 【無限ループ防止の仕組み】
  #   controller_name で除外リストを確認し、
  #   オンボーディング・認証関連コントローラーでは実行しない。
  def redirect_to_onboarding_if_needed
    # terms_agreement を除外リストに追加（F-3 追加）
    #
    # 【なぜ terms_agreement を除外するのか】
    #   first_login_at が nil のユーザーが /terms_agreement にアクセスしたとき、
    #   除外リストがないと onboarding_step5_path にリダイレクトされてしまう。
    #   「同意 → オンボーディング」の順番を守るため除外する。
    #
    # 【なぜ settings を除外するのか】
    #   first_login_at が nil のユーザーが /settings にアクセスした際に
    #   onboarding_step5_path にリダイレクトされないようにするため。
    #   設定ページ（退会処理含む）はオンボーディング前でもアクセスできるべき。
    return if controller_name.in?(%w[onboardings sessions users errors pages terms_agreement password_resets settings habits])
    return unless current_user&.first_login_at.nil?

    # H-5変更: 初回ログインユーザーをstep2（習慣テンプレート選択 1/2）から開始する
    # onboardings コントローラーは除外リストに含まれているため
    # step2 → step5 の遷移中にこの before_action が再度発動してループしない
    redirect_to onboarding_step2_path, notice: t("onboarding.welcome")
  end

  # ============================================================
  # F-3 追加: 利用規約未同意ユーザーを同意ページへ強制リダイレクト
  # ============================================================
  #
  # 【ホワイトリスト方式 vs コントローラー名リスト方式の違い】
  #   controller_name で除外リストを管理すると、
  #   コントローラーを追加するたびにリストの更新が必要になり漏れやすい。
  #   request.path で許可パスを明示する方が安全で漏れにくい。
  #
  # 【除外パスの説明】
  #   terms_agreement_path: 同意ページ自体（無限ループ防止のため除外）
  #   terms_path:           利用規約を読むページ（未同意でも読む必要がある）
  #   privacy_path:         プライバシーポリシーを読むページ（同上）
  #   logout_path:          同意しないユーザーがログアウトできるようにするため
  def redirect_to_terms_agreement_if_needed
    # 未ログインユーザーは require_login に処理を委ねるためスキップ
    return unless logged_in?

    # すでに同意済みのユーザーはそのまま通す
    return if current_user.terms_agreed?

    # OmniAuth コールバックとエラーページは除外する
    # （コールバック中にリダイレクトするとループする）
    return if controller_name.in?(%w[omniauth_callbacks errors])

    # 許可された特定パスへのアクセスは除外する
    # （同意ページ・規約ページ・ログアウトは未同意でもアクセス可能にする）
    allowed_paths = [
      terms_agreement_path,
      terms_path,
      privacy_path,
      logout_path,
      settings_path  # F-6 追加: 退会処理ページは未同意でもアクセス可能
    ]
    return if request.path.in?(allowed_paths)

    # 上記以外にアクセスしようとした未同意ログイン済みユーザーを同意ページへ強制リダイレクト
    redirect_to terms_agreement_path,
                alert: "サービスをご利用いただくには、利用規約およびプライバシーポリシーへの同意が必要です。"
  end

  # ============================================================
  # E-4 追加: safe_redirect_path?（オープンリダイレクト防止）
  # ============================================================
  #
  # 【役割】
  #   redirect_to パラメータとして渡されたパスが、
  #   自アプリ内のパスかどうかを検証する。
  #
  # 【なぜこのチェックが必要なのか（オープンリダイレクト攻撃の説明）】
  #   攻撃者が以下のような URL を作成してユーザーにクリックさせる:
  #     https://habitflow.example.com/login?redirect_to=http://evil.com/phishing
  #   ユーザーがログインすると http://evil.com/phishing に飛ばされてしまう。
  #   これを「オープンリダイレクト攻撃」と呼ぶ。
  #
  # 【検証方法の詳細（すべての条件を満たす必要がある）】
  #   1. path が nil や空文字でないこと
  #   2. path が "//" で始まっていないこと（ダブルスラッシュ攻撃対策）
  #      → "//evil.com" はブラウザによっては外部ホスト指定として解釈される
  #      → URI.parse("//evil.com").host が "evil.com" を返すため先に弾く必要がある
  #   3. URI.parse が例外なく解析できること
  #   4. uri.host が nil であること
  #      → ホスト名がない = 相対パス（/tasks や /weekly_reflections/new）
  #      → ホスト名がある = 絶対URL（http://evil.com）→ 拒否
  #   5. path が "/" で始まること
  #      → "javascript:alert(1)" のような攻撃を拒否
  #
  # 【各入力値の結果】
  #   "/tasks"              → host: nil → ✅ 安全（true）
  #   "/tasks?tab=must"     → host: nil → ✅ 安全（true）
  #   "http://evil.com"     → host: "evil.com" → ❌ 危険（false）
  #   "//evil.com"          → ② で先に弾く → ❌ 危険（false）
  #   "javascript:alert(1)" → 例外発生 → ❌ 危険（false）
  #   nil / ""              → ① blank?チェックで弾く → ❌ 危険（false）
  def safe_redirect_path?(path)
    # ① path が nil や空文字の場合は安全でないとみなす
    return false if path.blank?

    # ② ダブルスラッシュ始まりは外部ホスト指定として悪用できるため先に弾く
    #    URI.parse("//evil.com").host が "evil.com" を返してしまうブラウザがある。
    #    この1行で "//evil.com" を確実に排除できる。
    return false if path.start_with?("//")

    # ③ URI.parse でパスを解析する
    #    解析に失敗した場合（不正な URI）は例外が発生するため rescue で false を返す
    uri = URI.parse(path)

    # ④ ホスト名がない（相対パス）かつ "/" で始まるパスのみ安全とみなす
    #    uri.host.nil?           → "/tasks" のような相対パスは host が nil になる
    #    path.start_with?("/")   → "javascript:alert()" のような攻撃を弾く
    uri.host.nil? && path.start_with?("/")
  rescue URI::InvalidURIError
    # URI.parse が例外を発生させた場合（不正な URI）は安全でない
    false
  end

  # ============================================================
  # H-1 追加: Bottom Navigation バッジ用データ取得ヘルパーメソッド
  # ============================================================
  #
  # 【設計方針】
  #   before_action にすると全ページで無条件にDBクエリが走る。
  #   helper_method として登録し、ビューで Bottom Navigation が
  #   レンダリングされるときだけ呼び出す設計にする。
  #   ||= でメモ化しているため、同一リクエスト内で複数回呼ばれても
  #   DBアクセスは1回だけ（パフォーマンス保護）。
  # ============================================================

  # bn_must_incomplete_count
  # ----------------------------------------------------------
  # 今週の未完了 Must タスクの件数を返す。
  # タスクタブに赤い数字バッジとして表示する。
  #
  # 【スコープ解説】
  #   .active       → deleted_at が nil（論理削除されていない）
  #   .not_archived → status が archived(3) 以外
  #   .must         → priority が must(0)
  #   .where.not    → done(2) と archived(3) を除外 = 純粋な未完了のみ
  #
  # 【未ログイン時のガード節】
  #   logged_in? が false の場合（LP・ログイン画面）は
  #   current_user が nil のため、即座に 0 を返してエラーを防ぐ。
  # ----------------------------------------------------------
  def bn_must_incomplete_count
    return 0 unless logged_in?

    # ||= でメモ化: 同一リクエスト内で何度呼ばれても SQL は1回だけ実行される
    @bn_must_incomplete_count ||= current_user.tasks
                                              .active
                                              .not_archived
                                              .must
                                              .where.not(
                                                status: [
                                                  Task.statuses[:done],
                                                  Task.statuses[:archived]
                                                ]
                                              )
                                              .count
  end
  helper_method :bn_must_incomplete_count

  # ----------------------------------------------------------
  # 【H-4 修正】last_analytics_viewed_at を基準にバッジ件数を計算するよう変更。
  #
  # 【変更前（H-1時点）の挙動】
  #   常に「直近7日以内」に完了した分析の件数を返していた。
  #   そのため、グラフページを開いて確認した後も、
  #   7日が経過するまでバッジが表示され続けてしまう問題があった。
  #
  # 【変更後（H-4）の挙動】
  #   current_user.user_setting.last_analytics_viewed_at（グラフページを
  #   最後に開いた日時）を基準時刻にする。
  #   この時刻以降に完了した分析だけを「未確認」としてカウントする。
  #   グラフページを開く → touch_analytics_viewed_at! が呼ばれる →
  #   基準時刻が「今」に更新される → 古い分析は基準時刻より前になり
  #   カウントされなくなる → バッジが 0 になる、という流れで
  #   「グラフタブを開いたタイミングでバッジがリセットされる」を実現する。
  #
  # 【last_analytics_viewed_at が nil の場合のフォールバック】
  #   一度もグラフページを開いたことがない新規ユーザーは nil になる。
  #   nil のまま基準時刻にすると「全期間の分析」が対象になってしまい、
  #   大昔の分析完了でもバッジが表示され続ける可能性がある。
  #   H-1 時点の設計（7日以内）を踏襲し、nil の場合は 7.days.ago を
  #   フォールバックの基準時刻として使う。
  #
  # 【PMVV分析の判定に updated_at を使う理由】
  #   UserPurpose には「分析完了日時」専用のカラムが存在しない。
  #   PurposeAnalysisJob が analysis_state を :completed に更新する際、
  #   ActiveRecord が自動的に updated_at を現在時刻に更新するため、
  #   「completed? かつ updated_at が基準時刻以降」で判定できる。
  # ----------------------------------------------------------
  def bn_ai_analysis_count
    return 0 unless logged_in?

    @bn_ai_analysis_count ||= begin
      # 基準時刻: グラフページを最後に開いた日時。未訪問なら7日前にフォールバックする。
      since = current_user.user_setting&.last_analytics_viewed_at || 7.days.ago

      count = 0

      # ── PMVV分析の完了チェック ──
      # UserPurpose.current_for: user_purpose.rb 定義済みのクラスメソッド
      # completed?: analysis_state == 'completed' の場合に true（enum定義済み）
      # &. でpurposeがnilの場合のNoMethodErrorを防ぐ
      purpose = UserPurpose.current_for(current_user)
      count += 1 if purpose&.completed? && purpose.updated_at >= since

      # ── 週次振り返りAI分析の完了チェック ──
      # since（基準時刻）以降に作成された振り返りAI分析レコードを集計する
      recent_count = AiAnalysis
        .joins(:weekly_reflection)
        .where(
          weekly_reflections: { user_id: current_user.id },
          analysis_type: AiAnalysis.analysis_types[:weekly_reflection]
        )
        # ── H-9 追加: 最新の分析のみをカウントする ─────────────────────────────
        # 【なぜ is_latest: true で絞り込むのか】
        #   同じ週次振り返りに対してAI再分析を行うと、AiAnalysis レコードが複数生成される。
        #   AiAnalysis の before_create :deactivate_previous_analyses が
        #   古い分析を is_latest: false に更新するため、最新は常に1件だけが is_latest: true になる。
        #   この絞り込みが無いと、再分析で is_latest: false になった古い分析（actions_json を持つ）も
        #   すべてカウントされ、グラフタブの青バッジが「3」のように過大表示されるバグが起きる。
        #   （schema.rb の index_ai_analyses_latest_weekly_reflection_unique により
        #    「1振り返り＝is_latest:true は最大1件」がDB制約でも保証されている）
        #
        # 【ai_analyses: { is_latest: true } とテーブル名を明示する理由】
        #   joins(:weekly_reflection) でテーブルを結合しているため、単に is_latest: true と書くと
        #   どのテーブルのカラムか曖昧になりうる。ai_analyses: { ... } と明示して
        #   確実に ai_analyses.is_latest を指定する。
        #   （index_ai_analyses_on_is_latest_true 部分インデックスが効くため高速）
        .where(ai_analyses: { is_latest: true })
        # ────────────────────────────────────────────────────────────────────────
        .where("ai_analyses.created_at >= ?", since)
        .where.not(actions_json: nil)
        .count

      count += recent_count
      count
    end
  end
  helper_method :bn_ai_analysis_count
end
