# frozen_string_literal: true

# ==============================================================================
# メールのジョブの引数をログに書かない（2026-12 追加）
# ==============================================================================
#
# 【なぜ必要か】
#   Active Job は、初めからジョブの引数をログに書く（log_arguments が true）。
#   deliver_later で送るメールは ActionMailer::MailDeliveryJob になり、
#   引数にはメールに渡した値がそのまま入る。
#   パスワードリセットのメールでは、リセット用の生のトークン（24時間使える）が
#   「Enqueued ... with arguments:」の行に出て、本番のログに残っていた。
#   filter_parameters はリクエストのパラメータにしか効かず、ジョブの引数は隠れない。
#
# 【なぜ MailDeliveryJob だけなのか】
#   ほかのジョブ（ストリークの計算・通知の数のリセットなど）は、引数に秘密の値を持たない。
#   メールはどのメーラーも同じ MailDeliveryJob を通るので、ここを止めれば全部のメールに効く。
#   「Enqueued」「Performing」の行は残るので、メールを送ったこと自体はログで追える。
#
# 【on_load(:action_mailer) を使う理由】
#   起動のときに Action Mailer を早く読み込まないように、読み込まれたあとで設定する。
# ==============================================================================
ActiveSupport.on_load(:action_mailer) do
  ActionMailer::MailDeliveryJob.log_arguments = false
end
