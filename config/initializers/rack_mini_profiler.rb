# config/initializers/rack_mini_profiler.rb
#
# ==============================================================================
# 【このファイルの役割】
# rack-mini-profiler gem の設定ファイルです。
# ブラウザの左上に「このページで何回SQLが実行されたか・何ミリ秒かかったか」を
# リアルタイムで表示します（開発環境のみ）。
#
# 【require の名前はハイフン】
# gem の中にあるファイルは lib/rack-mini-profiler.rb なので、ハイフンで書く。
# 以前は "rack_mini_profiler"（アンダースコア）と書いていて読み込めず、
# rescue LoadError で警告だけにしていたため、一度も動いていないことに気づけなかった。
# そのため rescue はやめ、読み込めないときは起動時のエラーで分かるようにした。
#
# 【initialize! を呼ぶ理由】
# Gemfile で require: false にしているため、Rails の自動の準備には間に合わない。
# 公式の手順どおり、手で読み込んだあとに initialize! を呼ぶ。
# https://github.com/MiniProfiler/rack-mini-profiler/blob/master/docs/integrations.md
# ==============================================================================

if Rails.env.development?
  require "rack-mini-profiler"

  # Rails に組み込む（ミドルウェアの追加・SQL と画面の計測）
  Rack::MiniProfilerRails.initialize!(Rails.application)

  Rack::MiniProfiler.config.tap do |config|
    # バッジの表示位置。top-left / top-right / bottom-left / bottom-right から選ぶ
    config.position = "top-left"

    # false … ページを開いたとき、最初からバッジを表示する
    config.start_hidden = false

    # Turbo Drive でページを移動しても、バッジが消えないようにする
    config.enable_hotwire_turbo_drive_support = true
  end
end
