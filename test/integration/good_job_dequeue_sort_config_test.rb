# frozen_string_literal: true

require "test_helper"

# ==============================================================================
# GoodJob がジョブを取り出す順番の設定のテスト（2026-12 追加）
#
# 【なぜ確かめるのか】
#   GoodJob 4.24.2 から「次のメジャーの版で、取り出す順番を created_at（登録した順）から
#   scheduled_at（実行する予定の時刻の順）に変える」という DEPRECATION の警告が出る。
#   HabitFlow はタスクのアラームのように wait_until で時刻を決めたジョブを使うので、
#   予定の時刻の順のほうが合っている。今のうちに新しい動きに切り替えておく。
# ==============================================================================
class GoodJobDequeueSortConfigTest < ActiveSupport::TestCase
  test "ジョブは実行する予定の時刻（scheduled_at）の順に取り出す" do
    assert_equal :scheduled_at, Rails.application.config.good_job.dequeue_query_sort
  end
end
