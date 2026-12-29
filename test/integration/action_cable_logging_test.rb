require "test_helper"

# Action Cable のログに、画面の自動更新の署名つきの名前を書かないことを確かめるテスト
class ActionCableLoggingTest < ActiveSupport::TestCase
  test "Action Cable は警告とエラーだけをログに書く" do
    logger = ActionCable.server.config.logger

    assert_not logger.info?, "info のログには、署名つきの名前と IP アドレスが入ります。"
    assert logger.warn?, "警告とエラーは、ログに残す必要があります。"
  end
end
