require "test_helper"

module ApplicationCable
  # 画面の自動更新（WebSocket）の接続に、ログインが必要なことを確かめるテスト
  class ConnectionTest < ActionCable::Connection::TestCase
    setup { @user = users(:one) }

    test "ログイン中なら接続できる" do
      connect session: { user_id: @user.id, auth_version: @user.auth_version }

      assert_equal @user, connection.current_user
    end

    test "ログインしていなければ接続を断る" do
      assert_reject_connection { connect }
    end

    test "退会したユーザーの接続を断る" do
      @user.update_column(:deleted_at, Time.current)

      assert_reject_connection { connect session: { user_id: @user.id, auth_version: @user.auth_version } }
    end

    test "すべての端末からログアウトしたあとの、古いセッションでの接続を断る" do
      assert_reject_connection { connect session: { user_id: @user.id, auth_version: @user.auth_version + 1 } }
    end
  end
end
