# test/integration/stale_csrf_token_test.rb
#
# ==============================================================================
# 古い画面からの送信（CSRF トークンの不一致）と、エラー処理の登録順のテスト
# ==============================================================================
#
# 【このテストで保証すること（2026-12-06 の本番の不具合）】
#   ① 細かい例外（404・CSRF）の処理が、StandardError より優先される順番で登録されている
#   ② fetch（Turbo Stream）で古いトークンなら、保存せずに 422 と X-Stale-Page を返し、
#      次の画面に表示する案内を flash に入れる（以前は本番で 500 になっていた）
#   ③ JSON や Accept の指定がない fetch でも、同じく 422 と X-Stale-Page を返す
#   ④ 画面のフォーム（Turbo）からの送信は、元の画面へ戻して案内を表示する
#   ⑤ ログインしていなければトップページへ戻す
#   ⑥ 本番のエラー処理でも、見つからないレコードは 500 ではなく 404 になる
#   ⑦ 500 として処理するのは、本番の設定かつ Rails が 5xx とする例外だけ
#
# 【本番と同じエラー処理を、このテストの中だけ有効にする】
#   ApplicationController.rescue_unexpected_errors は本番だけ true になる設定。
#   本番で起きた不具合を確かめるため setup で true にし、teardown で必ず元に戻す。
#   CSRF の検証（allow_forgery_protection）も同じく、このテストの中だけ有効にする。
#
# 【実行方法】
#   docker compose exec web bin/rails test test/integration/stale_csrf_token_test.rb
# ==============================================================================
require "test_helper"

# ── ① ⑦ 登録の順番と、500 にする条件（画面を使わずに確かめる） ─────────────
class ApplicationControllerRescueOrderTest < ActiveSupport::TestCase
  test "細かい例外の処理が、StandardError より優先される順番で登録されている" do
    # rescue_handlers: [例外クラス名, 処理] の配列。あとにあるものほど優先される
    names = ApplicationController.rescue_handlers.map(&:first)
    standard_error = names.index("StandardError")

    assert_not_nil standard_error, "StandardError の rescue_from が、この環境で登録されていません"
    %w[ActiveRecord::RecordNotFound ActionController::InvalidAuthenticityToken].each do |name|
      assert_operator names.index(name), :>, standard_error,
                      "#{name} が StandardError より前に登録されていて、本番では 500 になります"
    end
  end

  test "500 として処理するのは、本番の設定かつ Rails が 5xx とする例外だけ" do
    controller = ApplicationController.new
    original = ApplicationController.rescue_unexpected_errors

    ApplicationController.rescue_unexpected_errors = true
    assert controller.send(:handle_unexpected_error?, RuntimeError.new("boom"))
    assert_not controller.send(:handle_unexpected_error?, ActionController::ParameterMissing.new(:habit))

    ApplicationController.rescue_unexpected_errors = false
    assert_not controller.send(:handle_unexpected_error?, RuntimeError.new("boom"))
  ensure
    ApplicationController.rescue_unexpected_errors = original
  end
end

# ── ②〜⑥ 実際のリクエストで確かめる ───────────────────────────────────────
class StaleCsrfTokenTest < ActionDispatch::IntegrationTest
  # 「ほかのタブでログインし直して古くなったトークン」の代わりに送る値
  STALE_TOKEN = "stale-token".freeze
  # Turbo がフォームを送るときの Accept（先頭が Turbo Stream で、text/html も含む）
  TURBO_FORM_ACCEPT = "text/vnd.turbo-stream.html, text/html, application/xhtml+xml".freeze

  setup do
    @user = users(:one)

    # ログインは CSRF の検証を有効にする前に行う（log_in_as はトークンを送らないため）
    log_in_as(@user)

    @habit = @user.habits.active.first
    assert_not_nil @habit, "users(:one) の有効な習慣が fixture にありません"

    # 元の値を先に両方覚えてから変える（teardown で必ず戻す）
    @original_forgery_protection = ActionController::Base.allow_forgery_protection
    @original_rescue_unexpected  = ApplicationController.rescue_unexpected_errors
    ActionController::Base.allow_forgery_protection = true
    ApplicationController.rescue_unexpected_errors  = true
  end

  teardown do
    ActionController::Base.allow_forgery_protection = @original_forgery_protection
    ApplicationController.rescue_unexpected_errors  = @original_rescue_unexpected
  end

  # ── ② fetch（Turbo Stream）───────────────────────────────────────────────
  test "fetch（Turbo Stream）で古いトークンなら、保存せずに 422 と X-Stale-Page を返す" do
    assert_no_difference "HabitRecord.count" do
      post habit_habit_records_path(@habit),
           params:  { completed: "1" },
           headers: { "X-CSRF-Token" => STALE_TOKEN, "Accept" => "text/vnd.turbo-stream.html" }
    end

    assert_response :unprocessable_entity
    assert_equal "true", response.headers[ApplicationController::STALE_PAGE_HEADER]
    assert_equal I18n.t("stale_page.retry"), flash[:warning]
  end

  # ── ③ JSON・Accept の指定なし ────────────────────────────────────────────
  test "JSON や Accept の指定がない fetch でも、422 と X-Stale-Page を返す" do
    [ "application/json", "*/*" ].each do |accept|
      post habit_habit_records_path(@habit),
           params:  { completed: "1" },
           headers: { "X-CSRF-Token" => STALE_TOKEN, "Accept" => accept }

      assert_response :unprocessable_entity, "Accept: #{accept}"
      assert_equal "true", response.headers[ApplicationController::STALE_PAGE_HEADER], "Accept: #{accept}"
    end
  end

  # ── ④ 画面のフォーム ─────────────────────────────────────────────────────
  test "画面のフォーム（Turbo）からの送信は、元の画面へ戻して案内を表示する" do
    post habit_habit_records_path(@habit),
         params:  { completed: "1", authenticity_token: STALE_TOKEN },
         headers: { "Accept" => TURBO_FORM_ACCEPT, "HTTP_REFERER" => settings_url }

    assert_response :see_other
    assert_redirected_to settings_url

    follow_redirect!
    assert_response :success
    assert_select "[role='alert']", text: /#{Regexp.escape(I18n.t("stale_page.retry"))}/
  end

  # ── ⑤ ログインしていない ─────────────────────────────────────────────────
  test "ログインしていなければ、トップページへ戻す" do
    reset! # Cookie を消して、ログインしていない状態にする

    post habit_habit_records_path(@habit),
         params:  { completed: "1", authenticity_token: STALE_TOKEN },
         headers: { "Accept" => TURBO_FORM_ACCEPT }

    assert_redirected_to root_path
  end

  # ── ⑥ 本番のエラー処理でも 404 ──────────────────────────────────────────
  test "本番のエラー処理でも、見つからないレコードは 500 ではなく 404 になる" do
    # ここで確かめたいのは 404 なので、このテストだけ CSRF の検証を外す（teardown で戻る）
    ActionController::Base.allow_forgery_protection = false

    patch habit_habit_record_path(@habit, 0),
          params:  { completed: "1" },
          headers: { "Accept" => "text/vnd.turbo-stream.html" }

    assert_response :not_found
  end
end
