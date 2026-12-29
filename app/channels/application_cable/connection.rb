module ApplicationCable
  # 画面の自動更新（Turbo Streams の WebSocket）の接続
  #
  # 【ログインを確かめる理由】
  #   購読する名前は署名つきで、推測や改ざんはできない。ただし署名には期限がないため、
  #   名前が漏れると、ログインしていない人でも購読できてしまう。
  #   turbo_stream_from があるのはログイン後の画面だけなので、接続にもログインを必要にする。
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      self.current_user = user_from_session || reject_unauthorized_connection
    end

    private

    # RememberLogin#user_from_session と同じ条件で確かめる
    #   （退会していない・ログインの世代番号が合っている）。
    #   「ログインしたままにする」の自動ログインは、画面を開いた時点でセッションが
    #   作られるため、ここではセッションだけを見ればよい。
    def user_from_session
      user_id = request.session[:user_id]
      return nil if user_id.blank?

      user = User.active.find_by(id: user_id)
      user if user && request.session[:auth_version].to_i == user.auth_version
    end
  end
end
