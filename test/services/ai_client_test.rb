# frozen_string_literal: true

require "test_helper"

# ==============================================================================
# AiClient の単体テスト
#   AI クライアントのフォールバック構造とエラーハンドリングを検証する。
# ==============================================================================
class AiClientTest < ActiveSupport::TestCase
  setup do
    # provider を明示せず生成（デフォルト = ENV["AI_PROVIDER"] または "gemini"）。
    @ai_client = AiClient.new
  end

  # ----------------------------------------------------------------------------
  # 【テストの目的】
  #   Gemini も Groq も失敗した「全プロバイダ失敗」の最悪ケースで、
  #   最終セーフティネットが notify_sentry を1回呼ぶことを保証する。
  #   将来 AiClient を修正しても「Sentry 通知の書き忘れ（先祖返り）」を自動検知できる。
  #
  # 【なぜ gemini_available? を false に stub するのか】
  #   実物の analyze は、gemini_available? が true だと gemini_with_retry を、
  #   false だと call_groq（フォールバック）を呼ぶ。ここでは経路を単純化するため
  #   gemini_available? を false に固定し、call_groq だけを失敗させて
  #   最終 rescue に確実に到達させる。
  # ----------------------------------------------------------------------------
  test "全プロバイダ失敗時に notify_sentry が1回呼ばれ、nil が返ること" do
    notifications = []

    # ① Gemini を使えない状態にして、必ず Groq フォールバックへ進ませる。
    @ai_client.stub(:gemini_available?, false) do
      # ② Groq も失敗させる（モデル廃止 404 を模したエラー）。
      @ai_client.stub(:call_groq, ->(_prompt) { raise StandardError, "Groq 404 Model Not Found" }) do
        # ③ notify_sentry を差し替え、「呼ばれた事実」と引数だけ記録する。
        #    実際に Sentry へネットワーク送信しないので、外部依存なくテストできる。
        @ai_client.stub(:notify_sentry, ->(exception, level:, extra:) {
          notifications << { exception_class: exception.class.name, level: level, extra: extra }
        }) do
          # ④ 実行。全プロバイダ失敗で最終 rescue に到達するはず。
          result = @ai_client.analyze("テスト用プロンプト")

          # 既存仕様どおり nil が返ることを確認。
          assert_nil result
        end
      end
    end

    # notify_sentry がちょうど1回呼ばれたこと（二重通知でない）。
    assert_equal 1, notifications.length

    # 通知レベルが :error であること。
    assert_equal :error, notifications.first[:level]

    # モデル廃止の診断に使う groq_model が記録されていること。
    assert_equal AiClient::GROQ_MODEL, notifications.first[:extra][:groq_model]

    # ★ ユーザーの prompt 本文を Sentry に送っていないこと（個人情報保護）。
    refute notifications.first[:extra].key?(:prompt_snippet)
    refute notifications.first[:extra].key?(:prompt)
  end

  # ----------------------------------------------------------------------------
  # 【テストの目的】（2026-12 追加）
  #   gemini-2.5-flash は 2026-12-01 から gemini-3.5-flash-lite に自動で回されている。
  #   既定のモデル名が公式の後継になっていることと、Gemini 3.x で勧められていない
  #   temperature をリクエストに入れていないことを確かめる。
  #
  # 【なぜ build_faraday_connection を差し替えるのか】
  #   本物の HTTP 通信をせずに、call_gemini が「どの URL に・どんな本文を」送るかだけを
  #   見るため。FakeGeminiConnection は post に渡されたブロックで本文を受け取り、
  #   Gemini の形の返事（candidates → content → parts → text）を返す。
  # ----------------------------------------------------------------------------
  FakeGeminiRequest = Struct.new(:params, :headers, :body)

  class FakeGeminiResponse
    attr_reader :body

    def initialize(body)
      @body = body
    end

    def success?
      true
    end
  end

  class FakeGeminiConnection
    attr_reader :endpoint, :request

    def post(endpoint)
      @endpoint = endpoint
      @request  = FakeGeminiRequest.new({}, {}, nil)
      yield @request
      FakeGeminiResponse.new(
        { "candidates" => [ { "content" => { "parts" => [ { "text" => "{\"ok\":true}" } ] } } ] }
      )
    end
  end

  test "Gemini の既定のモデルは gemini-3.5-flash-lite" do
    assert_equal "gemini-3.5-flash-lite", AiClient::DEFAULT_GEMINI_MODEL
  end

  test "Gemini へのリクエストに temperature を入れず、使ったモデル名を返す" do
    conn = FakeGeminiConnection.new
    original_key = ENV["GEMINI_API_KEY"]
    ENV["GEMINI_API_KEY"] = "test-key"

    result = nil
    @ai_client.stub(:build_faraday_connection, conn) do
      result = @ai_client.send(:call_gemini, "テスト用プロンプト")
    end

    assert_equal "/v1beta/models/#{AiClient::GEMINI_MODEL}:generateContent", conn.endpoint
    refute conn.request.body[:generationConfig].key?(:temperature)
    assert_equal 8192, conn.request.body[:generationConfig][:maxOutputTokens]
    assert_equal AiClient::GEMINI_MODEL, result[:model]
  ensure
    ENV["GEMINI_API_KEY"] = original_key
  end

  # ----------------------------------------------------------------------------
  # 【テストの目的】（2026-12 追加）
  #   notify_sentry は以前 defined?(Sentry) で判定していたが、Sentry の gem は
  #   どの環境でも読み込まれるため、テストや開発でも capture_exception を呼んでいた。
  #   Sentry が初期化されていない（本番以外）ときは呼ばず、ログだけにすることを確かめる。
  # ----------------------------------------------------------------------------
  test "Sentry が初期化されていないときは capture_exception を呼ばない" do
    called = false
    Sentry.stub(:capture_exception, ->(*_args, **_opts) { called = true }) do
      @ai_client.send(:notify_sentry, StandardError.new("テスト用のエラー"))
    end

    refute called, "Sentry が初期化されていないときは capture_exception を呼ばないべき"
  end
end
