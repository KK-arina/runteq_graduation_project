# test/integration/rack_mini_profiler_config_test.rb
require "test_helper"

# rack-mini-profiler の設定（config/initializers/rack_mini_profiler.rb）を確認するテスト
#
# 【ファイルの中身を確認する理由】
#   このツールは開発環境でだけ動くため、テスト環境では画面のバッジを確かめられない。
#   require の名前の間違いで一度も動いていなかったのに、
#   エラーを握りつぶしていて気づけなかったため、設定の書き方をここで守る。
class RackMiniProfilerConfigTest < ActiveSupport::TestCase
  SOURCE = Rails.root.join("config/initializers/rack_mini_profiler.rb").read

  test "require しているファイルが、gem の中に実在する" do
    # 行の先頭が require の行だけを見る（コメントは除く）
    name = SOURCE[/^\s*require "([^"]+)"/, 1]

    # resolve_feature_path … require で読み込まれるファイルを探す。無ければ nil を返す
    assert $LOAD_PATH.resolve_feature_path(name.to_s), "#{name} というファイルは、どの gem にもありません。"
  end

  test "手で読み込んだあとに initialize! を呼んでいる" do
    assert SOURCE.match?(/^\s*Rack::MiniProfilerRails\.initialize!\(Rails\.application\)/), "initialize! を呼ばないと、画面にバッジが出ません。"
  end
end
