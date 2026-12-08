# test/jobs/weekly_reflection_analysis_job_test.rb
#
# WeeklyReflectionAnalysisJob テスト（E-1追加: UserPurpose 5フィールド必須化対応）
#
# 【E-1追加での変更内容】
#   「PMVVが存在する場合は...」テスト内の UserPurpose.create! に
#   mission / value / current_situation を追加する。

require "test_helper"

class WeeklyReflectionAnalysisJobTest < ActiveSupport::TestCase
  def setup
    @user = User.create!(
      name:                  "テストユーザー",
      email:                 "test_job_#{SecureRandom.hex(4)}@example.com",
      password:              "password",
      password_confirmation: "password",
      first_login_at:        1.month.ago
    )

    @user_setting = @user.user_setting

    week_start = Date.new(2026, 4, 20)
    @reflection = WeeklyReflection.create!(
      user:                 @user,
      week_start_date:      week_start,
      week_end_date:        week_start + 6.days,
      direct_reason:        "残業が多かった",
      background_situation: "朝の時間を活用する",
      next_action:          "朝型に切り替える",
      reflection_comment:   "来週は改善したい"
    )
    @reflection.complete!
  end

  test "AI分析が成功するとAiAnalysisレコードが作成される" do
    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, success_response, [ String ])

    AiClient.stub(:new, mock_client) do
      assert_difference "AiAnalysis.count", 1 do
        WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
      end
    end

    mock_client.verify

    analysis = AiAnalysis.order(:created_at).last
    assert_equal @reflection.id,     analysis.weekly_reflection_id
    assert_equal "weekly_reflection", analysis.analysis_type
    assert_equal "テスト分析コメント", analysis.analysis_comment
    assert_equal true,               analysis.is_latest
    assert_not_nil                   analysis.input_snapshot
    assert_not_nil                   analysis.actions_json
  end

  test "AI分析が成功するとai_analysis_countがインクリメントされる" do
    initial_count = @user_setting.ai_analysis_count

    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, success_response, [ String ])

    AiClient.stub(:new, mock_client) do
      WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
    end

    mock_client.verify

    @user_setting.reload
    assert_equal initial_count + 1, @user_setting.ai_analysis_count
  end

  test "PMVVが存在する場合はinput_snapshotにPMVV情報が含まれる" do
    # ── E-1追加: mission / value / current_situation を追加 ──────────────
    #
    # 【変更理由】
    #   UserPurpose の5フィールドが presence: true になったため、
    #   mission / value / current_situation がないと create! でエラーになる。
    user_purpose = UserPurpose.create!(
      user:              @user,
      purpose:           "家族との時間を大切にしたい",
      mission:           "毎朝の習慣を身につける",          # E-1追加
      vision:            "毎朝6時に起きられる自分",
      value:             "家族との夕食は削らない",           # E-1追加
      current_situation: "夜11時に寝ているが睡眠の質が悪い", # E-1追加
      is_active:         true,
      analysis_state:    :completed
    )
    # ────────────────────────────────────────────────────────────────────────

    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, success_response, [ String ])

    AiClient.stub(:new, mock_client) do
      WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
    end

    mock_client.verify

    analysis = AiAnalysis.order(:created_at).last
    assert_not_nil analysis.input_snapshot["user_purpose"]
    assert_equal   user_purpose.id, analysis.input_snapshot["user_purpose"]["id"]
  end

  test "PMVVが存在しなくても正常に動作する" do
    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, success_response, [ String ])

    AiClient.stub(:new, mock_client) do
      assert_difference "AiAnalysis.count", 1 do
        WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
      end
    end

    mock_client.verify

    analysis = AiAnalysis.order(:created_at).last
    assert_nil analysis.input_snapshot["user_purpose"]
  end

  test "AIがnilを返した場合はAiAnalysisが作成されない" do
    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, nil, [ String ])

    AiClient.stub(:new, mock_client) do
      assert_no_difference "AiAnalysis.count" do
        WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
      end
    end

    mock_client.verify

    @user_setting.reload
    assert_equal 0, @user_setting.ai_analysis_count
  end

  test "月次上限に達している場合はAI分析がスキップされる" do
    @user_setting.update!(
      ai_analysis_count:         10,
      ai_analysis_monthly_limit: 10
    )

    AiClient.stub(:new, -> { raise "AiClient が呼ばれるべきではありません" }) do
      assert_no_difference "AiAnalysis.count" do
        WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
      end
    end
  end

  test "WeeklyReflectionが存在しない場合はジョブが静かに終了する" do
    assert_nothing_raised do
      WeeklyReflectionAnalysisJob.perform_now(999_999_999)
    end
  end

  test "input_snapshotに振り返りの全フィールドが含まれる" do
    mock_client = Minitest::Mock.new
    mock_client.expect(:analyze, success_response, [ String ])

    AiClient.stub(:new, mock_client) do
      WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
    end

    mock_client.verify

    analysis = AiAnalysis.order(:created_at).last
    snapshot = analysis.input_snapshot

    assert_equal @reflection.id.to_s,    snapshot["weekly_reflection_id"].to_s
    assert_equal "残業が多かった",        snapshot["direct_reason"]
    assert_equal "朝の時間を活用する",    snapshot["background_situation"]
    assert_equal "朝型に切り替える",      snapshot["next_action"]
    assert_not_nil snapshot["analyzed_at"]
  end

  private

  def success_response
    json_body = {
      analysis_comment:        "テスト分析コメント",
      root_cause:              "テスト根本原因",
      coaching_message:        "テストコーチングメッセージ",
      improvement_suggestions: "テスト改善提案",
      actions: [
        { type: "habit", title: "朝の読書",     description: "集中力が上がるため", frequency: "毎日", priority: "must"   },
        { type: "habit", title: "夜の振り返り", description: "翌日の準備ができるため", frequency: "毎日", priority: "should" },
        { type: "habit", title: "週次計画",     description: "優先度が整理できるため", frequency: "週1回", priority: "could" },
        { type: "task",  title: "睡眠環境を整える",     description: "質の高い睡眠のため", priority: "must"   },
        { type: "task",  title: "朝のルーティン設計",   description: "習慣化のため",       priority: "should" },
        { type: "task",  title: "スマホ使用ルール設定", description: "集中力維持のため",   priority: "could"  }
      ],
      crisis_detected: false
    }.to_json

    { text: json_body, model: "gemini-3.5-flash-lite" }
  end

  # ============================================================
  # G-7 テスト: 振り返り分析完了時にダッシュボードブロードキャストが呼ばれること
  # ============================================================
  test "G-7: 振り返り分析完了時に broadcast_dashboard_completion が呼ばれること" do
    fake_client = Object.new
    fake_client.define_singleton_method(:analyze) { |_prompt| {
      text: '{"analysis_comment":"テスト","improvement_suggestions":"改善","root_cause":"原因","coaching_message":"コーチング","actions":[],"crisis_detected":false}',
      model: "gemini-3.5-flash-lite"
    }}

    AiClient.stub(:new, fake_client) do
      job = WeeklyReflectionAnalysisJob.new

      called = false
      job.define_singleton_method(:broadcast_dashboard_completion) do |_r|
        called = true
      end

      job.perform(@reflection.id)

      assert called, "broadcast_dashboard_completion が呼ばれませんでした"
    end
  end

  test "G-7: broadcast_replace_to がダッシュボード用ストリームと正しいターゲットで呼ばれること" do
    fake_client = Object.new
    fake_client.define_singleton_method(:analyze) { |_prompt| {
      text: '{"analysis_comment":"テスト","improvement_suggestions":"改善","root_cause":"原因","coaching_message":"コーチング","actions":[],"crisis_detected":false}',
      model: "gemini-3.5-flash-lite"
    }}

    broadcast_calls = []
    Turbo::StreamsChannel.stub(:broadcast_replace_to,
      ->(stream, **opts) { broadcast_calls << { stream: stream, target: opts[:target] } }
    ) do
      AiClient.stub(:new, fake_client) do
        WeeklyReflectionAnalysisJob.perform_now(@reflection.id)
      end
    end

    dashboard_stream = "dashboard_notifications_#{@user.id}"
    dashboard_call   = broadcast_calls.find { |c| c[:stream] == dashboard_stream }

    assert_not_nil dashboard_call,
      "ダッシュボード用ストリーム '#{dashboard_stream}' へのブロードキャストが見つかりませんでした。\n" \
      "実際に呼ばれたストリーム: #{broadcast_calls.map { |c| c[:stream] }.inspect}"

    assert_equal "dashboard_reflection_completion_banner", dashboard_call[:target],
      "target が 'dashboard_reflection_completion_banner' ではありませんでした"
  end

  # ============================================================
  # G-9 テスト①: PROMPT_VERSION が v2.0 に更新されていることを確認
  # ============================================================
  #
  # 【なぜこのテストが必要か】
  #   G-9 でスキーマを拡張したため、プロンプトのバージョンを
  #   v1.0 → v2.0 に上げた。古いバージョンのまま本番稼働すると
  #   「どのバージョンのプロンプトで生成されたか」のログ追跡が困難になる。
  #   定数が正しく更新されたことをテストで担保する。
  test "G-9: PROMPT_VERSION が v2.0 であること" do
    assert_equal "v2.0", WeeklyReflectionAnalysisJob::PROMPT_VERSION
  end

  # ============================================================
  # G-9 テスト②: build_prompt に習慣一覧が含まれることを確認
  # ============================================================
  #
  # 【なぜ send を使うのか】
  #   build_prompt は private メソッドのため、外部から直接呼び出せない。
  #   Ruby の send メソッドを使うと private メソッドにもアクセスできる。
  #   ユニットテストでは「内部ロジックが正しいか」を確認するために使う。
  test "G-9: build_prompt に現在の習慣一覧が含まれること" do
    habit = Habit.create!(
      user:             @user,
      name:             "テスト習慣G9",
      measurement_type: :check_type,
      weekly_target:    5
    )

    job    = WeeklyReflectionAnalysisJob.new
    prompt = job.send(:build_prompt, @reflection, nil, [ habit ], [])

    # 習慣名がプロンプトに含まれることを確認する
    assert_includes prompt, "テスト習慣G9"
    # 習慣一覧セクションのヘッダーが含まれることを確認する
    assert_includes prompt, "現在登録されている習慣一覧"
    # AIへの指示に habit_modify type の例が含まれることを確認する
    assert_includes prompt, "habit_modify"
    # AIへの指示に habit_delete type の例が含まれることを確認する
    assert_includes prompt, "habit_delete"
  end

  # ============================================================
  # G-9 テスト③: build_prompt にタスク一覧が含まれることを確認
  # ============================================================
  test "G-9: build_prompt に Must/Should タスク一覧が含まれること" do
    task = Task.create!(
      user:      @user,
      title:     "テストタスクG9",
      priority:  :must,
      status:    :todo,
      task_type: :normal
    )

    job    = WeeklyReflectionAnalysisJob.new
    prompt = job.send(:build_prompt, @reflection, nil, [], [ task ])

    # タスク名がプロンプトに含まれることを確認する
    assert_includes prompt, "テストタスクG9"
    # タスク一覧セクションのヘッダーが含まれることを確認する
    assert_includes prompt, "現在登録されているタスク一覧"
    # AIへの指示に task_modify type の例が含まれることを確認する
    assert_includes prompt, "task_modify"
  end

  # ============================================================
  # G-9 テスト④: 習慣・タスクが空配列の場合でも正常動作することを確認
  # ============================================================
  #
  # 【なぜこのテストが必要か】
  #   新規ユーザーや習慣・タスクを全削除したユーザーの場合、
  #   空配列が渡される。その際にエラーにならないことを担保する。
  test "G-9: 習慣・タスクが空配列でも build_prompt が正常動作すること" do
    job    = WeeklyReflectionAnalysisJob.new
    prompt = job.send(:build_prompt, @reflection, nil, [], [])

    # 空の場合のフォールバックメッセージが含まれることを確認する
    assert_includes prompt, "アクティブな習慣がありません"
    assert_includes prompt, "アクティブなタスクがありません"
    # 空配列でも JSON フォーマット指示が含まれることを確認する
    assert_includes prompt, "habit_modify"
  end

  # ============================================================
  # G-9 テスト⑤: build_input_snapshot に習慣・タスクが含まれることを確認
  # ============================================================
  #
  # 【なぜスナップショットに習慣・タスクを含めるのか】
  #   habit_modify/habit_delete の提案が「この分析時点でどの習慣を
  #   指していたか」を後から確認・デバッグできるようにするため。
  #   ユーザーが後から習慣名を変更しても、元の名前がスナップショットに残る。
  test "G-9: build_input_snapshot に習慣・タスクのスナップショットが含まれること" do
    habit = Habit.create!(
      user:             @user,
      name:             "スナップショット習慣G9",
      measurement_type: :check_type,
      weekly_target:    3
    )
    task = Task.create!(
      user:      @user,
      title:     "スナップショットタスクG9",
      priority:  :should,
      status:    :todo,
      task_type: :normal
    )

    job      = WeeklyReflectionAnalysisJob.new
    snapshot = job.send(:build_input_snapshot, @reflection, nil, [ habit ], [ task ])

    # 習慣のスナップショットが配列として含まれることを確認する
    assert snapshot[:habits].is_a?(Array), "habits が配列であること"
    assert_equal 1, snapshot[:habits].size
    assert_equal "スナップショット習慣G9", snapshot[:habits][0][:name]
    assert_equal 3, snapshot[:habits][0][:weekly_target]

    # タスクのスナップショットが配列として含まれることを確認する
    assert snapshot[:tasks].is_a?(Array), "tasks が配列であること"
    assert_equal 1, snapshot[:tasks].size
    assert_equal "スナップショットタスクG9", snapshot[:tasks][0][:title]
    assert_equal "should", snapshot[:tasks][0][:priority]
  end
end
