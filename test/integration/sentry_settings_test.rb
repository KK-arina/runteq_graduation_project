# frozen_string_literal: true

require "test_helper"

# ==============================================================================
# Sentry の設定の中身のテスト（2026-12 追加・Sentry 7 への更新）
#
# 【なぜこのテストが要るのか】
#   config/initializers/sentry.rb は「SENTRY_DSN があるとき（本番）だけ」Sentry.init する。
#   テストの環境には DSN がないので、これまで設定の中身は一度もテストで確かめていなかった。
#   設定を SENTRY_SETTINGS（lambda）に分け、新しい Sentry::Configuration に当てて中身を確かめる。
#   Sentry.init は呼ばないので、ほかのテストに Sentry の状態が漏れない。
#
# 【Sentry 7 で確かめたいこと】
#   - send_default_pii（非推奨）のかわりに data_collection で、個人の情報を集めないこと
#   - 7.0 から初めから有効になった Logs に、ログを送らないこと
# ==============================================================================
class SentrySettingsTest < ActiveSupport::TestCase
  def build_config
    config = Sentry::Configuration.new
    SENTRY_SETTINGS.call(config)
    config
  end

  test "IP アドレス・リクエストの本文・ジョブの引数・SQL のパラメータを集めない" do
    data_collection = build_config.data_collection

    assert_equal false, data_collection.user_info
    assert_equal [], data_collection.http_bodies
    assert_equal false, data_collection.queues
    assert_equal false, data_collection.database_query_data
  end

  test "Sentry の Logs にはログを送らない（before_send_log が nil を返す）" do
    assert_nil build_config.before_send_log.call(:log, {})
  end

  test "送るのは本番だけで、404 系の例外は送らない" do
    config = build_config

    assert_equal %w[production], config.enabled_environments
    assert_includes config.excluded_exceptions, "ActiveRecord::RecordNotFound"
    assert_includes config.excluded_exceptions, "ActionController::RoutingError"
  end
end
