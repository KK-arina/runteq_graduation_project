# test/integration/good_job_threads_config_test.rb
#
# ==============================================================================
# GoodJob のスレッド数と、データベースの接続数（max_connections）の設定のテスト
# ==============================================================================
#
# 【このテストで保証すること】
#   ① GoodJob のスレッド数は、非推奨の max_threads ではなく threads で設定している
#   ② max_threads の設定が、どのファイルにも残っていない
#      （以前は production.rb の 2 が initializer の 3 に上書きされ、効いていなかった）
#   ③ データベースの max_connections が、GoodJob の async モードで必要な数以上ある
#      （Puma のスレッド数 + 1 + 2 + GoodJob のスレッド数。GoodJob の README の計算式）
#
# 【実行方法】
#   docker compose exec web bin/rails test test/integration/good_job_threads_config_test.rb
# ==============================================================================
require "test_helper"

class GoodJobThreadsConfigTest < ActiveSupport::TestCase
  # 設定ファイルの場所（中身の文字を調べるため）
  CONFIG_FILES = %w[
    config/initializers/good_job.rb
    config/environments/production.rb
    config/environments/development.rb
    config/environments/test.rb
    config/application.rb
  ].freeze

  test "GoodJob のスレッド数は threads で設定している" do
    threads = Rails.application.config.good_job.threads

    assert_kind_of Integer, threads, "config.good_job.threads が設定されていません"
    assert_operator threads, :>=, 1
  end

  test "非推奨の max_threads の設定が、どのファイルにも残っていない" do
    CONFIG_FILES.each do |path|
      full_path = Rails.root.join(path)
      next unless File.exist?(full_path)

      # コメント行（# で始まる行）は説明なので除いて調べる
      code = File.readlines(full_path).reject { |line| line.strip.start_with?("#") }.join
      assert_no_match(/good_job\.max_threads/, code, "#{path} に config.good_job.max_threads が残っています")
    end
  end

  test "データベースの max_connections が、GoodJob の async モードで必要な数以上ある" do
    puma_threads = Integer(ENV.fetch("RAILS_MAX_THREADS", 3))
    job_threads  = Rails.application.config.good_job.threads
    # 1: ジョブの通知を待つ LISTEN 用 / 2: cron と実行の管理用
    required = puma_threads + 1 + 2 + job_threads

    pool = ActiveRecord::Base.connection_pool.db_config.max_connections
    assert_operator pool, :>=, required, "max_connections（#{pool}）が必要な数（#{required}）より少ないです"
  end
end
