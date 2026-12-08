# test/integration/puma_config_test.rb
require "test_helper"

# config/puma.rb の設定を確かめるテスト
#
# 【なぜファイルの中身を確認するのか】
#   Puma の設定は本番（マルチプロセス）で起動したときにしか読まれない部分があり、
#   通常のテストでは実行されない。そのため、設定ファイルの文字列で確認する。
#
# 【確かめること】
#   ① Puma 8 で削除される古い設定名（on_worker_boot）を使っていない
#   ② GoodJob（async モード）を fork の前に止め、各 Worker の中で動かし直している
#      （2026-12-08 の本番で、親プロセスで動いたまま fork された GoodJob が原因と考えられる
#       固まりが起きたため。GoodJob の README の Puma の設定どおり）
class PumaConfigTest < ActiveSupport::TestCase
  PUMA_CONFIG = Rails.root.join("config/puma.rb").read

  # 指定したフック（before_fork など）の do 〜 end の中身を取り出す
  def hook_body(name)
    PUMA_CONFIG[/^\s*#{name} do\n(.*?)^\s*end$/m, 1]
  end

  test "Worker 起動時の DB 再接続は新しい名前 before_worker_boot で設定されている" do
    assert_match(/^\s*before_worker_boot do$/, PUMA_CONFIG)
  end

  test "Puma 8 で削除される on_worker_boot を使っていない" do
    assert_no_match(/^\s*on_worker_boot\b/, PUMA_CONFIG)
  end

  test "fork の前に、親プロセスの GoodJob を止めている" do
    body = hook_body("before_fork")
    assert_not_nil body, "before_fork がありません"
    assert_match(/GoodJob\.shutdown/, body)
  end

  test "各 Worker の起動時に、GoodJob を動かし直している" do
    body = hook_body("before_worker_boot")
    assert_not_nil body, "before_worker_boot がありません"
    assert_match(/GoodJob\.restart/, body)
  end

  test "Worker を止めるときに、GoodJob を止めている" do
    body = hook_body("before_worker_shutdown")
    assert_not_nil body, "before_worker_shutdown がありません"
    assert_match(/GoodJob\.shutdown/, body)
  end

  test "親プロセスが終わるときだけ、GoodJob を止めている" do
    body = hook_body("at_exit")
    assert_not_nil body, "at_exit がありません"
    assert_match(/GoodJob\.shutdown if defined\?\(GoodJob\) && Process\.pid == main_pid/, body)
  end
end
