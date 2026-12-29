# frozen_string_literal: true

# ==============================================================================
# Action Cable のログを、警告とエラーだけにする（2026-12 追加）
# ==============================================================================
#
# 【なぜ必要か】
#   Action Cable は、画面を離れるたびに
#   「Unsubscribing from channel: {... "signed_stream_name": "..."}」と書く。
#   この署名つきの名前は、画面の自動更新を購読するための値で、期限がない。
#   filter_parameters はこの行には効かないため、info のログごと止める。
#   接続の開始と終了の行（IP アドレスが入る）も、書かれなくなる。
#
# 【残るもの】
#   接続を断ったこと・処理の失敗などの警告とエラーは、今までどおり残る。
#   Rails 本体が書く「Started GET "/cable" for ...」の行も残る。
# ==============================================================================
ActiveSupport.on_load(:action_cable) do
  self.logger = ActiveSupport::TaggedLogging.new(ActiveSupport::Logger.new($stdout, level: Logger::WARN))
end
