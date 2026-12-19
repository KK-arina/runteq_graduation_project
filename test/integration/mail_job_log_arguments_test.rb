require "test_helper"

# ==============================================================================
# メールのジョブの引数をログに書かないことのテスト（2026-12 追加）
# ==============================================================================
#
# 【なぜ必要か】
#   Active Job は、初めからジョブの引数をログに書く（log_arguments が true）。
#   パスワードリセットのメールは deliver_later で送るため、
#   「Enqueued ActionMailer::MailDeliveryJob ... with arguments:」の行に
#   リセット用の生のトークンがそのまま出て、本番のログに残っていた。
#   filter_parameters はリクエストのパラメータにしか効かず、ジョブの引数は隠れない。
# ==============================================================================
class MailJobLogArgumentsTest < ActiveSupport::TestCase
  SECRET = "secret-token-for-log-test".freeze

  setup do
    @io = StringIO.new
    @original_logger = ActiveJob::Base.logger
    ActiveJob::Base.logger = ActiveSupport::Logger.new(@io)
  end

  teardown do
    ActiveJob::Base.logger = @original_logger
  end

  test "パスワードリセットのメールを予約しても、トークンはログに出ない" do
    PasswordMailer.reset_password(User.first!, SECRET).deliver_later

    # ログ自体は書かれていること（ログが止まっているだけで通るのを防ぐ）
    assert_includes @io.string, "MailDeliveryJob"
    refute_includes @io.string, SECRET, "メールのジョブの引数（リセットのトークン）がログに出ている"
  end
end
