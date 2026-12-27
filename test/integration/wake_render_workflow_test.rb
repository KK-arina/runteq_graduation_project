# test/integration/wake_render_workflow_test.rb
require "test_helper"

# Render を起こすワークフロー（.github/workflows/wake_render.yml）の設定を確認するテスト
#
# 【ファイルの中身を確認する理由】
#   ワークフローは GitHub の上でしか動かないため、
#   「安全な設定になっているか」を設定ファイルの中身で確認する。
class WakeRenderWorkflowTest < ActiveSupport::TestCase
  WORKFLOW = YAML.safe_load(Rails.root.join(".github/workflows/wake_render.yml").read)

  test "API と手動でだけ起動し、遅れやすい schedule は使わない" do
    # YAML では on: が true（真偽値）として読まれるため、両方の書き方で取り出す
    triggers = WORKFLOW["on"] || WORKFLOW[true]

    assert_equal [ "workflow_dispatch" ], triggers.keys
  end

  test "リポジトリへの権限を何も渡さない" do
    assert_equal({}, WORKFLOW["permissions"])
  end

  test "止まらなくなっても打ち切られる" do
    assert_equal 15, WORKFLOW.dig("jobs", "wake", "timeout-minutes")
  end

  test "約9分間は起こし続け、打ち切りの時間より前に自分で終わる" do
    job = WORKFLOW.dig("jobs", "wake")
    limit = job.dig("steps", 0, "env", "WAKE_LIMIT_SECONDS")

    assert_equal 540, limit
    # 最後の1回（最大60秒）と待ち時間（最大60秒）を足しても、打ち切りの時間に収まること
    assert_operator limit + 60 + 60, :<, job["timeout-minutes"] * 60
  end

  test "429（回数の制限）のときは、次に試すまで60秒あける" do
    script = WORKFLOW.dig("jobs", "wake", "steps", 0, "run")

    assert script.match?(/"\$\{code\}" = "429" \]; then\s+wait_seconds=60/), "429 のときの待ち時間が60秒ではありません。"
    assert script.include?('sleep "${wait_seconds}"'), "決めた待ち時間だけ待つ書き方になっていません。"
  end
end
