# HabitFlow（ハビットフロー）

> **甘えを可視化する** — 習慣 × PDCA × AI で自己成長を加速する

<br>

## 📸 画面イメージ

<br>

<p align="center">
  <img src="docs/screenshots/dashboard_1.png" width="30%" alt="ダッシュボード">
  <img src="docs/screenshots/weekly_reflection_1.png" width="30%" alt="週次振り返り">
  <img src="docs/screenshots/habits_index_1.png" width="30%" alt="習慣一覧">
</p>

<p align="center">
  <em>ダッシュボード &nbsp;&nbsp;&nbsp; 週次振り返り &nbsp;&nbsp;&nbsp; 習慣管理</em>
</p>

<br>

---

<br>

## 🧭 利用フロー

<br>

```mermaid
flowchart LR
    A[🗒️ 習慣を作成] --> B[✅ 毎日チェック]
    B --> C[📊 週次振り返り]
    C --> D[🔍 原因分析]
    D --> E[📝 改善アクション]
    E --> B
    C -->|未完了| F[🔒 PDCAロック]
    F -->|完了で解除| C
```

<br>

---

<br>

[![Ruby](https://img.shields.io/badge/Ruby-3.4.13-CC342D?style=flat-square&logo=ruby)](https://www.ruby-lang.org/)
[![Rails](https://img.shields.io/badge/Rails-8.1.4.1-CC0000?style=flat-square&logo=ruby-on-rails)](https://rubyonrails.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?style=flat-square&logo=postgresql)](https://www.postgresql.org/)
[![Docker](https://img.shields.io/badge/Docker-対応済み-2496ED?style=flat-square&logo=docker)](https://www.docker.com/)
[![DB Migration](https://img.shields.io/badge/A--1_DBマイグレーション-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-1-db-migrations)
[![本番デプロイ](https://img.shields.io/badge/A--2_本番デプロイ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-2-production-deploy)
[![GoodJob](https://img.shields.io/badge/A--3_GoodJob導入-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-3-good-job)
[![Resend](https://img.shields.io/badge/A--4_Resendメール設定-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-4-resend-mailer)
[![A-5 habit_templates](https://img.shields.io/badge/A--5_habit__templates-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-5-habit-templates-seed)
[![DBインデックス監査](https://img.shields.io/badge/A--6_DBインデックス監査-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-6-db-index-audit)
[![DB Transaction](https://img.shields.io/badge/A--7_DBトランザクション設計-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/A-7-transaction-design)
[![B-1 数値型習慣](https://img.shields.io/badge/B--1_数値型習慣-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-1-numeric-habit)
[![B-2 除外日設定](https://img.shields.io/badge/B--2_除外日設定-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-2-habit-excluded-days)
[![B-3 ストリーク計算](https://img.shields.io/badge/B--3_ストリーク計算-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-3-streak-calculation)
[![B-4 アーカイブ機能](https://img.shields.io/badge/B--4_アーカイブ機能-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-4-habit-archive)
[![B-5 削除確認モーダル](https://img.shields.io/badge/B--5_削除確認モーダル-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-5-habit-menu-modal)
[![B-6 カラー・アイコン・並び替え](https://img.shields.io/badge/B--6_カラー・アイコン・並び替え-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-6-habit-color-icon-sort)
[![B-7 日次メモ](https://img.shields.io/badge/B--7_日次メモ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/B-7-habit-record-memo)
[![C-1 Task基本CRUD](https://img.shields.io/badge/C--1_Task基本CRUD-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-1-task-model-crud)
[![C-2 タスク完了チェック](https://img.shields.io/badge/C--2_タスク完了チェック-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-2-task-toggle-status)
[![C-3 タスク削除確認モーダル](https://img.shields.io/badge/C--3_タスク削除確認モーダル-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-3-task-delete-modal)
[![C-4 週次振り返りタスクスナップショット](https://img.shields.io/badge/C--4_週次振り返りタスクスナップショット-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-4-weekly-reflection-task-summary)
[![C-5 タスクアラーム通知](https://img.shields.io/badge/C--5_タスクアラーム通知-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-5-task-alarm-job)
[![C-6 ダッシュボードタスク達成率](https://img.shields.io/badge/C--6_ダッシュボードタスク達成率-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-6-dashboard-task-priority-stats)
[![C-7 タスクAI編集ページ](https://img.shields.io/badge/C--7_タスクAI編集ページ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/C-7-task-ai-edit)
[![D-1 UserPurposeモデル・PMVV入力ページ](https://img.shields.io/badge/D--1_UserPurpose・PMVV入力-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-1-user-purpose-model)
[![D-2 PMVV AI分析ジョブ](https://img.shields.io/badge/D--2_PMVV_AI分析ジョブ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-2-purpose-analysis-job)
[![D-3 PMVV目標管理・AI分析結果ページ](https://img.shields.io/badge/D--3_PMVV目標管理・AI分析結果-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-3-pmvv-show-and-ai-result)
[![D-4 週次振り返りAI分析ジョブ](https://img.shields.io/badge/D--4_週次振り返りAI分析ジョブ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-4-weekly-reflection-analysis-job)
[![D-5 危機介入機能](https://img.shields.io/badge/D--5_危機介入機能-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-5-crisis-intervention)
[![D-6 AIコスト上限管理](https://img.shields.io/badge/D--6_AIコスト上限管理-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-6-ai-cost-limit)
[![D-7 オンボーディングPMVV](https://img.shields.io/badge/D--7_オンボーディングPMVV-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-7-onboarding-pmvv-step)
[![D-8 習慣AI編集ページ](https://img.shields.io/badge/D--8_習慣AI編集ページ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-8-habit-ai-edit)
[![D-9 input_snapshotバリデーション](https://img.shields.io/badge/D--9_input__snapshot_バリデーション-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/D-9-ai-analysis-input-snapshot-validation)
[![D-10 AI APIレート制限](https://img.shields.io/badge/D--10_AI_APIレート制限-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/d-10-ai-rate-limit)
[![D-11 AIエラーハンドリングUX改善](https://img.shields.io/badge/D--11_AIエラーハンドリングUX改善-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/d-11-ai-error-handling-ux)
[![E-1 振り返りポイント必須化・気分スコア](https://img.shields.io/badge/E--1_振り返りポイント必須化・気分スコア-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/e-1-weekly-reflection-mood-enhancements)
[![E-2 振り返りスナップショット数値型対応](https://img.shields.io/badge/E--2_振り返りスナップショット数値型対応-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/e-2-habit-snapshot-numeric)
[![E-3 AI提案プレビューモーダル・リアルタイム更新](https://img.shields.io/badge/E--3_AI提案モーダル・リアルタイム更新-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/e3-ai-proposal-modal)
[![E-4 通知ディープリンク](https://img.shields.io/badge/E--4_通知ディープリンク-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/e4-deep-link)
[![E-5 振り返り詳細ページ強化](https://img.shields.io/badge/E--5_振り返り詳細ページ強化-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/e-5-reflection-show-enhancement)
[![F-1 OmniAuthGoogle](https://img.shields.io/badge/F--1_OmniAuth_Google-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/f-1-omniauth-google)
[![F-2 OmniAuth LINE](https://img.shields.io/badge/F--2_OmniAuth_LINE-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/f-2-omniauth-line)
[![F-3 利用規約同意](https://img.shields.io/badge/F--3_利用規約同意-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/f3-terms-agreement)
[![F-4 パスワードリセット](https://img.shields.io/badge/F--4_パスワードリセット-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/f4-password-reset)
[![F-5 rack-attackブルートフォース対策](https://img.shields.io/badge/F--5_rack--attack対策-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/F-5-rack-attack)
[![F-6 ユーザーデータ削除ポリシー](https://img.shields.io/badge/F--6_ユーザーデータ削除ポリシー-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/f-6-user-destroy-policy)
[![G-1 LINE通知基盤](https://img.shields.io/badge/G--1_LINE通知基盤-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g-1-line-notification)
[![G-2 週次レポートメール](https://img.shields.io/badge/G--2_週次レポートメール-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g2-weekly-report-mail)
[![G-3 通知設定ページ](https://img.shields.io/badge/G--3_通知設定ページ-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g3-notification-settings)
[![G-4 お休みモード設定](https://img.shields.io/badge/G--4_お休みモード設定-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g4-rest-mode)
[![G-5 CSVエクスポート](https://img.shields.io/badge/G--5_CSVエクスポート-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/G-5-csv-export)
[![G-6 設定ページ拡張](https://img.shields.io/badge/G--6_設定ページ拡張-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g6-settings-page-expansion)
[![G-7 ダッシュボードバナー通知](https://img.shields.io/badge/G--7_ダッシュボードバナー通知-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g7-dashboard-completion-banner)
[![G-8 AI分析カウント月次リセット](https://img.shields.io/badge/G--8_AI分析カウント月次リセット-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/G-8-monthly-ai-count-reset-test)
[![G-9 週次振り返りAI提案拡張](https://img.shields.io/badge/G--9_週次振り返りAI提案拡張-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/g-9-weekly-reflection-ai-proposal-extension)
[![H-1 Bottom Navigation](https://img.shields.io/badge/H--1_Bottom_Navigation-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/h1-bottom-navigation)
[![H-2 ボトムシートモーダル](https://img.shields.io/badge/H--2_ボトムシートモーダル-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/H-2-bottom-sheet-modal)
[![H-3 音声入力機能](https://img.shields.io/badge/H--3_音声入力機能-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/H-3-voice-input)
[![H-4 グラフ進捗分析](https://img.shields.io/badge/H--4_グラフ進捗分析-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/H-4-analytics-page)
[![H-5 オンボーディングstep2習慣テンプレート選択](https://img.shields.io/badge/H--5_オンボーディングstep2習慣テンプレート選択-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/H-5-onboarding-template-selection)
[![H-6 スマホ対応レスポンシブ調整](https://img.shields.io/badge/H--6_スマホ対応レスポンシブ調整-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/h-6-responsive-adjustment)
[![H-7 Empty State UI](https://img.shields.io/badge/H--7_Empty_State_UI-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/h-7-empty-state-ui)
[![H-8 パーソナライズAIコンテキスト生成](https://img.shields.io/badge/H--8_パーソナライズAIコンテキスト生成-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/h-8-personalize-ai-context)
[![H-9 N+1最適化・バナー永続化](https://img.shields.io/badge/H--9_N%2B1最適化・バナー永続化-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/H-9-n-plus-one-optimization)
[![H-10 危機介入バナー誤表示修正](https://img.shields.io/badge/H--10_危機介入バナー誤表示修正-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/h-10-crisis-skipped-banner)
[![I-1 統合・モデルテスト](https://img.shields.io/badge/I--1_統合・モデルテスト-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-1-integration-model-tests)
[![I-6 Solid Cacheキャッシュ戦略](https://img.shields.io/badge/I--6_Solid_Cacheキャッシュ戦略-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-6-solid-cache)
[![I-5 エラー監視](https://img.shields.io/badge/I--5_エラー監視(Sentry)-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-5-sentry)
[![I-2 セキュリティ最終確認](https://img.shields.io/badge/I--2_セキュリティ最終確認-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-2-security-final-check)
[![Rails 8.1・Ruby 3.4.10 最新化](https://img.shields.io/badge/Rails_8.1_%2F_Ruby_3.4.10-最新化・Dependabot導入-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-2-security-final-check)
[![I-3 本番動作確認](https://img.shields.io/badge/I--3_本番動作確認-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-3-production-check)
[![I-4 README・ドキュメント最終更新](https://img.shields.io/badge/I--4_READMEドキュメント最終更新-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/i-4-readme-docs-final-update)
[![ログイン保持・アクセシビリティ改善](https://img.shields.io/badge/ログイン保持・アクセシビリティ改善-完了-10b981?style=flat-square)](https://github.com/KK-arina/runteq_graduation_project/tree/feature/remember-me-login)
[![本リリース進捗](https://img.shields.io/badge/本リリース進捗-70%2F70_ISSUE完了-10b981?style=flat-square)]()

<br>

---

<br>

## 🌐 本番環境

<br>

**URL**: https://habitflow-web.onrender.com

<br>

| 項目 | 内容 |
|:---|:---|
| ホスティング | Render（無料プラン・Oregon） |
| データベース | Neon Serverless PostgreSQL 16（永続・無料・Oregon・0.25 CU 固定・直接の接続） |
| デプロイ | GitHub の `main` ブランチへの Push で自動実行（Auto-Deploy: On Commit） |
| Web サーバー | Puma 7.2.5（Worker: 2 / Thread: 3 / Cluster mode・`preload_app!`） |
| バックグラウンドジョブ | GoodJob 4.24.3（`:async` モード。Puma の各 Worker の中で、スレッド 2 で実行） |

<br>

> ⚠️ **Render 無料プランのスリープについて**<br>
> 15分間アクセスがないとサービスがスリープし、次に開くときは起動まで **約30〜60秒** かかります。<br>
> 朝と夜（毎日 6:00〜9:30・19:30〜23:00）は、10分おきにアプリを起こしているため、すぐに表示されます（詳細は下の「💡 スリープ対策」）。

<br>

> 📌 **Neon を採用した理由**<br>
> Render 内蔵の無料 PostgreSQL は作成から **90日で自動削除** される制限がある。<br>
> Neon Serverless Postgres は永続的な無料プランを提供しており、長期運用に最適。<br>
> Render と同じ Oregon（AWS US West 2）に置き、Web ↔ DB 間の通信の時間を短くしている（2026年11月にシンガポールから移行。technical-notes の 202）。<br>
> 接続は、ホスト名に `-pooler` を付けない「直接の接続」を使う。プール接続ではマイグレーションと GoodJob が正しく動かない（technical-notes の 233）。

<br>

---

<br>

### 🚧 本リリース開発進捗

<br>

| Week | テーマ | ISSUE | SP | 状態 |
|:---|:---|:---:|:---:|:---:|
| Week A | DB・インフラ基盤 | #A-1〜#A-7 | 24 | ✅ 完了 |
| Week B | 習慣機能拡張 | #B-1〜#B-7 | 28 | ✅ 完了 |
| Week C | タスク管理機能 | #C-1〜#C-7 | 28 | ✅ 完了 |
| Week D | AI分析・PMVV機能 | #D-1〜#D-11 | 42 | ✅ 完了 |
| Week E | 週次振り返り拡張 | #E-1〜#E-5 | 22 | ✅ 完了 |
| Week F | 認証拡張 | #F-1〜#F-6 | 21 | ✅ 完了 |
| Week G | 通知・設定拡張 | #G-1〜#G-9 | 34 | ✅ 完了 |
| Week H | フロントエンド強化 | #H-1〜#H-10 | 37 | ✅ 完了 |
| Week I | 品質・テスト・デプロイ | #I-1〜#I-6 | 22 | ✅ 完了 |
| **合計** | | **70** | **233** | |

<br>

#### ✅ 完了済みISSUE

<br>

| ISSUE | タイトル | 完了日 | ブランチ |
|:---|:---|:---:|:---|
| #A-1 | 本リリース用DBマイグレーション（全差分） | 2026-03-20 | feature/A-1-db-migrations |
| #A-2 | 本番環境デプロイ（Render + Neon PostgreSQL） | 2026-03-20 | feature/A-2-production-deploy |
| #A-3 | GoodJob 導入・非同期処理基盤構築 | 2026-03-20 | feature/A-3-good-job |
| #A-4 | Resend メール送信設定 | 2026-03-22 | feature/A-4-resend-mailer |
| #A-5 | habit_templates シードデータ・モデル作成 | 2026-03-22 | feature/A-5-habit-templates-seed |
| #A-6 | DBインデックス監査・最適化 | 2026-03-22 | feature/A-6-db-index-audit |
| #A-7 | DBトランザクション設計・複数テーブル更新の整合性保証 | 2026-03-22 | feature/A-7-transaction-design |
| #B-1 | 数値型習慣の記録・達成率計算・リフレクション手法対応 | 2026-03-27 | feature/B-1-numeric-habit |
| #B-2 | 習慣の除外日設定（habit_excluded_days） | 2026-03-28 | feature/B-2-habit-excluded-days |
| #B-3 | ストリーク計算・表示（current_streak / longest_streak） | 2026-03-29 | feature/B-3-streak-calculation |
| #B-4 | 習慣のアーカイブ機能（archived_at）| 2026-03-29 | feature/B-4-habit-archive |
| #B-5 | 習慣削除確認モーダル（M-1）⋯メニュー + デスクトップモーダル / スマホボトムシート | 2026-03-30 | feature/B-5-habit-menu-modal |
| #B-6 | 習慣のカラー・アイコン・Drag&Drop 並び替え（acts_as_list + SortableJS） | 2026-04-05 | feature/B-6-habit-color-icon-sort |
| #B-7 | habit_records.memo（日次メモ）機能 | 2026-04-06 | feature/B-7-habit-record-memo |
| #C-1 | Task モデル・基本 CRUD（Must/Should/Could優先度・todo/done/archived状態管理） | 2026-04-07 | feature/C-1-task-model-crud |
| #C-2 | タスクの完了チェック・ステータス管理（toggle_complete/archive/archive_all_done・Turbo Stream） | 2026-04-07 | feature/C-2-task-toggle-status |
| #C-3 | タスク削除確認モーダル（M-2）・手動タスク削除（ai_generated=false のみ削除可・デスクトップ中央モーダル/スマホボトムシート・Turbo Stream削除・トースト通知） | 2026-04-08 | feature/C-3-task-delete-modal |
| #C-4 | 週次振り返りのタスクスナップショット保存（weekly_reflection_task_summaries・was_completedフラグ・優先度別表示・toggle後モーダル再注入バグ修正） | 2026-04-08 | feature/C-4-weekly-reflection-task-summary |
| #C-5 | タスクアラーム通知（GoodJob + メール）・NotificationLogモデル・TaskAlarmJob・TaskMailer・alarm_enabled/scheduled_at/alarm_minutes_beforeフィールド追加・update時の再スケジュール・AlarmToggleController | 2026-04-12 | feature/C-5-task-alarm-job |
| #C-6 | ダッシュボードの Must/Should/Could 別タスク達成率表示・達成率カラーの全画面統一・習慣フォーム改善 | 2026-04-18 | feature/C-6-dashboard-task-priority-stats |
| #C-7 | タスクのAI編集ページ（11番・AI提案モーダル経由）session[:ai_context_task_id]によるアクセス制御・優先度変更不可の二重防御・ai_update_params・form_with + data: { turbo: false } | 2026-04-19 | feature/C-7-task-ai-edit |
| #D-1 | UserPurpose モデル・PMVV入力ページ（17番）・PMVV目標管理ページ（16番） | 2026-04-19 | feature/D-1-user-purpose-model |
| #D-2 | PMVV AI分析ジョブ（GoodJob + Gemini API / Groq フォールバック） | 2026-04-25 | feature/D-2-purpose-analysis-job |
| #D-3 | PMVV目標管理ページ（16番）・AI分析結果ページ（18番） | 2026-04-26 | feature/D-3-pmvv-show-and-ai-result |
| #D-4 | 週次振り返りAI分析ジョブ（GoodJob + Gemini API / Groq フォールバック） | 2026-04-26 | feature/D-4-weekly-reflection-analysis-job |
| #D-5 | 危機介入機能（Railsキーワード検出 + プロンプトルール） | 2026-05-03 | feature/D-5-crisis-intervention |
| #D-6 | AIコスト上限管理（ai_analysis_monthly_limit・14-Bモーダル） | 2026-05-03 | feature/D-6-ai-cost-limit |
| #D-7 | オンボーディング 5/5 PMVV入力ステップ | 2026-05-04 | feature/D-7-onboarding-pmvv-step |
| #D-8 | AI提案の習慣編集ページ（8番・AI経由限定）session[:ai_context_habit_id]によるアクセス制御・measurement_type変更不可の二重防御・ai_update_params・form_with + data: { turbo: false } | 2026-05-04 | feature/D-8-habit-ai-edit |
| #D-9 | AiAnalysis input_snapshot JSONBスキーマバリデーション | 2026-05-05 | feature/D-9-ai-analysis-input-snapshot-validation |
| #D-10 | AI API レート制限（連打防止）・favicon.ico UnknownFormat修正 | 2026-05-05 | feature/d-10-ai-rate-limit |
| #D-11 | AI APIエラーハンドリングUX改善（タイムアウト・失敗時） | 2026-05-06 | feature/d-11-ai-error-handling-ux |
| #E-1 | 振り返りポイント必須化・PMVV必須化・気分スコア・音声入力 | 2026-05-11 | feature/e-1-weekly-reflection-mood-enhancements |
| #E-2 | 振り返りの習慣スナップショット更新（数値型・単位対応） | 2026-05-13 | feature/e-2-habit-snapshot-numeric |
| #E-3 | AI提案プレビューモーダル・プログレスバーリアルタイム更新・AI分析完了通知 | 2026-05-16 | feature/e3-ai-proposal-modal |
| #E-4 | 通知ディープリンク実装（redirect_to パラメータ・オープンリダイレクト防止） | 2026-05-16 | feature/e4-deep-link |
| #E-5 | 振り返り詳細ページ（15番）の強化（AI分析コメント・ポーリング・免責バナー） | 2026-05-17 | feature/e-5-reflection-show-enhancement |
| #F-1 | OmniAuth Google ログイン | 2026-05-18 | feature/f-1-omniauth-google |
| #F-2 | OmniAuth LINE ログイン | 2026-05-21 | feature/f-2-omniauth-line |
| #F-3 | 利用規約・プライバシーポリシー同意（登録時必須） | 2026-05-23 | feature/f3-terms-agreement |
| #F-4 | パスワードリセット機能（Resend メール送信・BCryptトークン） | 2026-05-23 | feature/f4-password-reset |
| #F-5 | rack-attack によるブルートフォース対策 | 2026-05-23 | feature/F-5-rack-attack |
| #F-6 | ユーザーデータ削除ポリシー（退会時の論理削除 / カスケード設計） | 2026-05-24 | feature/f-6-user-destroy-policy |
| #G-1 | LINE Messaging API 通知基盤（Push通知・フォールバック・通知ログ） | 2026-05-31 | feature/g-1-line-notification |
| #G-2 | 週次レポートメール（毎週月曜日 GoodJob cron） | 2026-05-31 | feature/g2-weekly-report-mail |
| #G-3 | 通知設定ページ（UserSettingsController・トグルスイッチ・スライダー） | 2026-06-02 | feature/g3-notification-settings |
| #G-4 | お休みモード設定ページ（22番）・ストリーク維持 | 2026-06-06 | feature/g4-rest-mode |
| #G-5 | CSVエクスポート機能（習慣記録・タスク・振り返り） | 2026-06-07 | feature/G-5-csv-export |
| #G-6 | 設定ページ拡張（プロフィール編集・LINE/Google連携・タイムゾーン・AI使用状況）+ G-3通知設定修正 | 2026-06-10 | feature/g6-settings-page-expansion |
| #G-7 | AI分析完了時のダッシュボードリアルタイム通知バナー（PMVV目標分析・振り返りAI分析） | 2026-06-13 | feature/g7-dashboard-completion-banner |
| #G-8 | AI分析カウント月次リセットバッチのテスト追加（MonthlyAiCountResetJob） | 2026-06-13 | feature/G-8-monthly-ai-count-reset-test |
| #G-9 | 週次振り返りAI提案拡張（habit_modify/habit_delete/task_modify/goal_review・PROMPT_VERSION v2.0・maxOutputTokens 8192） | 2026-06-14 | feature/g-9-weekly-reflection-ai-proposal-extension |
| #H-1 | スマホ Bottom Navigation 実装（5タブ・バッジ・SafeArea対応・ia.yml連携） | 2026-06-14 | feature/h1-bottom-navigation |
| #H-2 | M-4退会確認モーダルのスマホボトムシート対応・全モーダルz-index修正・フッターBN対応 | 2026-06-14 | feature/H-2-bottom-sheet-modal |
| #H-3 | 音声入力機能（voice_input_controller.js）Web Speech API・リアルタイム追記・連打防止・複数フィールド排他制御・インライントースト表示 | 2026-06-21 | feature/H-3-voice-input |
| #H-4 | グラフ・進捗分析ページ（19番）Chart.js可視化（UMDビルド）・期間フィルター・N+1ゼロ設計・バッジ訪問ベースリセット・デスクトップ用ヘッダーリンク追加 | 2026-06-22 | feature/H-4-analytics-page |
| #H-5 | オンボーディング step2 習慣テンプレート選択（1/2）・step5 テンプレート確認（2/2） | 2026-06-26 | feature/H-5-onboarding-template-selection |
| #H-6 | スマホ対応レスポンシブ調整（iOS自動ズーム防止・タップ領域44px・横スクロール対応） | 2026-06-27 | feature/h-6-responsive-adjustment |
| #H-7 | Empty State UI 実装（共通パーシャル化・全画面統一） | 2026-06-28 | feature/h-7-empty-state-ui |
| #H-8 | パーソナライズAIコンテキスト生成（UserContextBuilderService） | 2026-06-29 | feature/h-8-personalize-ai-context |
| #H-9 | N+1クエリ検知・includes最適化（Habit#excluded_day_numbers の pluck→map）・グラフタブ青バッジ重複カウント修正（bn_ai_analysis_count に is_latest 絞り込み）・aria-current統一・PMVV/振り返り完了バナーの永続表示（✖を押すまでリロード後も残す） | 2026-07-09 | feature/H-9-n-plus-one-optimization |
| #H-10 | 危機介入レコードによるダッシュボード「分析中」誤表示の修正（最新AiAnalysisを is_latest で取得し `crisis_detected` で分岐・`@reflection_crisis_skipped` 追加・pending条件に `!@reflection_crisis_skipped`・💛「見送り」専用バナー・回帰テスト4件・`data-testid`検証・バナー文言のi18n化） | 2026-07-12 | feature/h-10-crisis-skipped-banner |
| #I-1 | 統合・モデルテスト（本リリース分）＋ `db:migrate:status` の `NO FILE` 棚卸し＋危機監査レコード保存バグ修正 | 2026-07-14 | feature/i-1-integration-model-tests |
| #I-6 | キャッシュ戦略設計（Solid Cache 導入・ダッシュボード/グラフ/AI分析結果ページのキャッシュ・`after_commit` 無効化）＋ Redis不要の単一DB構成 | 2026-07-18 | feature/i-6-solid-cache |
| #I-5 | エラー監視・本番ログ基盤構築（Sentry） | 2026-07-21 | feature/i-5-sentry |
| #I-2 | セキュリティ最終確認（Brakeman 0件 / 認可 / Strong Parameters / OmniAuth CSRF / CSV署名トークン / ai_context） | 2026-07-26 | feature/i-2-security-final-check |
| #I-3 | 本番動作確認（Render 本番の最終スモーク：本番設定/ENV 監査・Sentry 本番エラー修正・ストリークの cron 非依存化・CSP(blob/LINE)・/up ヘルスチェック・Lighthouse 対応・gem 脆弱性一括更新） | 2026-08-30 | feature/i-3-production-check |
| #I-4 | README・ドキュメント最終更新（本リリース機能反映・技術スタック実バージョン化・既知の制限事項の刷新・スクリーンショット更新・README分割スリム化・本番Groqモデル廃止対応＋全プロバイダ失敗のSentry検知追加） | 2026-09-05 | feature/i-4-readme-docs-final-update |

<br>

#### ✨ リリース後の追加改善

<br>

| 内容 | 完了日 | ブランチ |
|:---|:---:|:---|
| ログインしたままにする（メール・Google・LINE 対応・保持30日スライド／最長180日・設定画面で端末ごと／全端末の解除・ログアウト/パスワードリセット/退会で無効化）＋ アクセシビリティ改善（fieldset/legend・aria-pressed・label 関連付け・id 重複解消・dialog 属性）＋「AIなしで完了」した週に「AI分析中」が出続ける不具合と気分スコア保存漏れの修正 | 2026-11-14 | feature/remember-me-login |
| Sentry のノイズ除去（Turbo の読み込み中止の `AbortError` を送らない） | 2026-11-14 | fix/sentry-ignore-turbo-abort |
| ホーム画面に追加（PWA）・古い画面からのログアウトの修正 | 2026-11-15 | feature/pwa-home-screen-icon |
| msgpack の更新 | 2026-11-15 | chore/update-msgpack-1.8.7 |
| Lighthouse の指摘への対応（chart.js・SortableJS を使うページだけで読み込む・文中リンクの下線・コントローラーの二重読み込みの解消） | 2026-11-15 | perf/lazy-load-chart-sortable |
| Sentry のソースマップの配置・DB（Neon）を Render と同じオレゴンへ移行 | 2026-11-15 | fix/sentry-source-map |
| GoodJob の cron が本番で動いていなかった不具合の修正（`enable_cron`・存在しないクラス・タイムゾーン） | 2026-11-21〜22 | fix/good-job-cron・fix/cron-timezone |
| Sentry のブラウザ SDK を defer で読み込む・CI の修正・Ruby 3.4.13 への更新 | 2026-11-21 | perf/sentry-defer・fix/ci |
| 週次レポートが届いていなかった不具合（存在しない列 `recorded_on`）の修正 | 2026-11-23 | fix/weekly-report-record-date |
| 独自ドメイン（`mail.habitflow-arina.com`）でのメール送信・予約ドメイン宛てのメールを止める | 2026-11-23 | feature/custom-mail-domain・fix/skip-reserved-mail-domains |
| 本番ログの改善（`code`・`state` を隠す・Puma の設定名・画像変換の警告）・puma / rack-protection の脆弱性対応 | 2026-11-23 | chore/production-log-cleanup・chore/bump-puma-rack-protection |
| ダッシュボードの「ホーム画面に追加」バナー | 2026-11-23 | feature/dashboard-install-banner |
| 夜の定期ジョブの前に Render を起こす（cron-job.org → GitHub Actions の `workflow_dispatch`） | 2026-11-24 | ci/wake-render-via-dispatch |
| 存在しない `.js` の URL が 500 になる不具合・`find_each` で並び順が無視される警告の修正 | 2026-11-25 | fix/error-page-js-404・fix/streak-job-ignored-order |
| 管理画面（ユーザー・利用状況）と、作業中に見つけた不具合の修正（AI の連打防止・ログの個人情報・LINE ログインの統合・予約ドメインの判定・N+1・設定ファイルの説明） | 2026-11-28 | feature/admin-usage-dashboard |
| ヘッダーに管理者だけが見える「管理画面」へのリンク | 2026-11-28 | feature/admin-nav-link |
| 週次レポートで、止めたメールを「スキップ」として数える | 2026-12-02 | fix/weekly-report-skipped-count |
| gem の脆弱性対応（websocket-driver・addressable・rack・oauth2） | 2026-12-02〜06 | chore/bump-websocket-driver・chore/bump-addressable・chore/bump-rack |
| 古い画面から送信したときに、画面を読み込み直して案内を出す（CSRF）・`rescue_from` の順番の修正 | 2026-12-07 | fix/stale-csrf-token |
| Dependabot の整理・GitHub Actions を更新の対象に追加（あわせて Dependabot の #300 actions/checkout v7・#302 sentry 6.7.0 をマージ） | 2026-12-07 | chore/dependabot-github-actions |
| GoodJob 4.24.1 への更新（追加のマイグレーション）・Neon を直接の接続に変更 | 2026-12-08 | chore/gem-safe-updates |
| GoodJob のスレッド数の設定と DB の接続数（`max_connections`）の計算 | 2026-12-08 | fix/good-job-threads-config |
| Puma の cluster mode で GoodJob を fork の前後で止めて起こし直す（デプロイが終わらない不具合の修正） | 2026-12-08 | fix/puma-good-job-fork |
| 開発環境で Tailwind の watch が止まり、web のコンテナまで止まる不具合の修正 | 2026-12-08 | fix/tailwind-watch-always |
| gem の更新（good_job 4.24.2・faraday・resend・pg など）・crass の脆弱性対応（1.0.10）・GoodJob のジョブを予定の時刻の順に取り出す | 2026-12-19 | chore/gem-safe-updates-2026-12 |
| bootsnap 1.27.0・omniauth 2.4.3 への更新 | 2026-12-19 | chore/gem-updates-bootsnap-omniauth |
| Sentry 7.3 への更新（send_default_pii を data_collection に・Logs に送らない）・Sentry に送るかを Sentry.initialized? でそろえる | 2026-12-19 | chore/sentry-7 |
| メールのジョブの引数（パスワードリセットのトークン）をログに書かない | 2026-12-19 | fix/mail-job-log-arguments |
| Render が起きずに抜けた定期ジョブを、起きたときに登録し直す・夜の起動を約9分まで試す（429 のときは60秒あける） | 2026-12-27 | fix/cron-catch-up |
| gem の脆弱性対応（bootsnap・action_text-trix・rack-mini-profiler・rdoc・rubyzip・simplecov）・rack-mini-profiler が動いていなかった不具合の修正 | 2026-12-27 | chore/gem-security-2026-12 |
| gem の更新（puma 7.2.5 の脆弱性対応・good_job 4.24.3・faraday・resend・csv・tailwindcss-rails・debug） | 2026-12-29 | chore/gem-updates-2026-12-29 |
| nokogiri 1.20.0 への更新（HTML5 の解析でメモリを使いすぎる脆弱性の対応） | 2026-12-29 | chore/nokogiri-1-20 |
| 画面の自動更新（WebSocket）の接続にログインを必要にする・署名つきの名前をログに書かない | 2026-12-29 | fix/action-cable-auth |
| テストのあとに開発環境の web が止まる不具合の修正（docker-compose の `init: true`） | 2026-12-29 | fix/action-cable-auth |
| GoodJob の実行済みの記録が、24時間を過ぎても残る不具合の修正（ジョブを動かすたびに片づける） | 2027-01-01 | fix/good-job-cleanup |
| msgpack 1.8.8 への更新（JRuby だけが対象の脆弱性。HabitFlow への影響はない） | 2027-01-01 | chore/msgpack-1-8-8 |
| Gemini のモデルを gemini-3.5-flash-lite に変更（gemini-2.5-flash の自動転送への対応）・temperature を送らない・`GEMINI_MODEL` で変更可能に | 2026-12-08 | fix/gemini-model |

<br>

---

<br>

## 📋 サービス概要

<br>

HabitFlow は「なぜ習慣が続かないのか」の**真の原因**を究明し、改善サイクルを自動化する自己成長サポートアプリです。

<br>

### 作った理由（自分の体験から）

<br>

私は習慣を続けたいと思っていますが、「仕事が忙しい」「疲れていた」という表面的な言い訳で習慣が途切れ、同じパターンを繰り返していました。<br>
既存の習慣管理アプリは記録するだけで「なぜできなかったのか」を振り返る仕組みがなく、ToDo アプリとも別々で、管理が面倒でした。<br>
HabitFlow の最初の利用者は自分自身です。困っている本人が毎日使い込み、使いにくい所を直し続けられることを前提にしています。

<br>

### 解決する課題

<br>

多くの習慣管理アプリは「記録するだけ」で終わります。<br>
「仕事が忙しかった」「疲れていた」という表面的な言い訳で習慣が途切れ、同じ失敗を繰り返す。<br>
**この「甘え」は明文化・可視化されていないから許されてしまいます。**

<br>

### HabitFlow の解決アプローチ

<br>

1. **週次振り返り** — できなかった理由を明文化して記録
2. **PDCA強制ロック** — 振り返りを完了しないと新しい習慣を追加できない仕組み
3. **AI分析** — 振り返りと目標（PMVV）を Gemini（失敗したときは Groq）が分析し、「なぜ？」を掘り下げて真の原因と次の行動を提案

<br>

### 既存のサービスとの違い（使う人の体験として）

<br>

Habitica・Todoist・Notion と比べたとき、違いは「機能があるか」ではなく、次の体験にあります。

<br>

| 使う人の体験 | HabitFlow でそうなる仕組み |
|:---|:---|
| **「記録して終わり」にならない** | 先週の振り返りを完了しないと、新しい習慣を足せない（PDCA ロック）。記録と振り返りがつながる |
| **「忙しかった」で終わらせない** | 振り返りを「直接の理由・背景・次の行動」に分けて書き、AI が「なぜ？」を掘り下げて本当の原因と次の一手を返す |
| **目標と毎日の行動がつながる** | 目標（PMVV）から AI が習慣・タスクを提案し、採用したものがそのまま毎日の記録と週の振り返りに入る |
| **生活のリズムで続けられる** | 1日の区切りは AM4:00（夜更かしの記録が前の日に入る）。体調不良や旅行のときはお休みモードでストリークが途切れない |

<br>

---

<br>

## 📸 スクリーンショット

<br>

### ① ダッシュボード

今週の達成率と今日の習慣チェックリストを一覧表示します。ヘッダーから目標管理・グラフなど本リリースの各機能へアクセスできます。

<br>

![ダッシュボード 上部](docs/screenshots/dashboard_1.png)

<br>

![ダッシュボード 下部](docs/screenshots/dashboard_2.png)

<br>

---

<br>

### ② 週次振り返り

今週の習慣達成結果を確認し、振り返りコメントを記録する画面です。AI 分析コメントや過去の振り返り履歴も確認できます。

<br>

![週次振り返り 1](docs/screenshots/weekly_reflection_1.png)

<br>

![週次振り返り 2](docs/screenshots/weekly_reflection_2.png)

<br>

![週次振り返り 3](docs/screenshots/weekly_reflection_3.png)

<br>

---

<br>

### ③ 習慣一覧

登録済みの習慣と今週の進捗率をカード形式で表示します。ストリーク（連続達成）・カラー・アイコンで習慣を見分けられます。

<br>

![習慣一覧](docs/screenshots/habits_index_1.png)

<br>

---

<br>

### ④ タスク管理

Must / Should / Could の3段階で優先度を管理し、完了チェック・アーカイブができます。

<br>

![タスク管理](docs/screenshots/tasks_1.png)

<br>

---

<br>

### ⑤ グラフ・進捗分析

Chart.js による達成率の推移グラフ。期間フィルターで週・月単位の変化を確認できます。

<br>

![グラフ・進捗分析 1](docs/screenshots/analytics_1.png)

<br>

![グラフ・進捗分析 2](docs/screenshots/analytics_2.png)

<br>

---

<br>

### ⑥ PMVV 目標管理・AI 分析

Purpose / Mission / Vision / Value を登録し、AI が習慣・タスクとの整合性を分析します。

<br>

![PMVV 目標管理 1](docs/screenshots/pmvv_1.png)

<br>

![PMVV 目標管理 2](docs/screenshots/pmvv_2.png)

<br>

![PMVV 目標管理 3](docs/screenshots/pmvv_3.png)

<br>

---

<br>

### ⑦ スマホ版（Bottom Navigation）

スマホでは画面下部のタブバーから主要機能へ即座にアクセスできます。

<br>

<p align="center">
  <img src="docs/screenshots/mobile_1.png" width="40%" alt="スマホ版 Bottom Navigation">
</p>

<br>

---

<br>

## ✅ 実装済み機能一覧

<br>

### 認証機能

<br>

| 機能 | 説明 |
|:---|:---|
| ユーザー登録 | メールアドレス・パスワードで新規登録 |
| ログイン / ログアウト | bcrypt による安全な認証 |
| セッション管理 | `reset_session` によるセッション固定攻撃対策。「ログインしたままにする」なしの場合はブラウザを閉じるとログアウト |
| ログインしたままにする | チェックすると最後の利用から30日（使うたびに延長・最長180日）ログインを保持。メールアドレス・Google・LINE のどのログインでも利用可能 |
| ログイン保持の管理 | 設定画面から「この端末」「すべての端末」のログイン保持を解除。ログアウト・パスワードリセット・退会時は自動で解除 |

<br>

### 習慣管理機能

<br>

| 機能 | 説明 |
|:---|:---|
| 習慣の登録 | 習慣名（最大50文字）と週次目標回数（1〜7回）を設定 |
| 習慣の削除 | 論理削除（`deleted_at`）で過去データを保持したまま削除 |
| 日次記録 | チェックボックスをクリックするだけで即時保存（ページリロード不要） |
| 週次進捗統計 | 今週の達成率・達成日数を自動計算して表示 |

<br>

### ダッシュボード

<br>

| 機能 | 説明 |
|:---|:---|
| 今週の達成率 | 全習慣の平均達成率をプログレスバーで表示 |
| 今日の習慣チェックリスト | 今日記録すべき習慣の一覧をチェックボックス付きで表示 |
| PDCA ロック警告バナー | 振り返り未完了時に警告バナーを表示（振り返りページへの導線付き） |

<br>

### 週次振り返り機能

<br>

| 機能 | 説明 |
|:---|:---|
| 振り返り一覧 | 過去の完了済み振り返りと今週の達成率サマリーを表示 |
| 振り返り入力 | 今週の習慣実績を確認しながらコメント（最大1000文字）を記録 |
| 振り返り詳細 | 保存済みの振り返り内容と習慣別達成率を閲覧 |
| スナップショット保存 | 振り返り時点の習慣名・目標値を永続保存（後から習慣を変更しても過去記録は正確に表示） |

<br>

### PDCA 強制ロック機能

<br>

| 機能 | 説明 |
|:---|:---|
| ロック発動 | 月曜 AM4:00 以降、前週の振り返りが未完了の場合に自動ロック |
| ロック中の制限 | 習慣の新規追加・削除をブロック（日次記録のチェックは継続可能） |
| ロック自動解除 | 振り返りを完了すると即時解除され、緑色のバナーで通知 |

<br>

### UI / UX

<br>

| 機能 | 説明 |
|:---|:---|
| レスポンシブデザイン | スマホ・タブレット・PC すべてに対応 |
| ハンバーガーメニュー | モバイルでのナビゲーション |
| トースト通知 | 操作結果をフェードアウトアニメーション付きで表示 |
| カスタムエラーページ | 404 / 422 / 500 エラーページをカスタムデザインで表示 |
| アクセシビリティ | WCAG 2.1 AA 基準準拠（スキップリンク・ARIA 属性・キーボード操作対応）。選択式の項目を `fieldset` / `legend` でグループ化し、色・アイコンの選択状態を `aria-pressed` で読み上げ、モーダルに `role="dialog"` を付与 |

<br>

---

<br>

## 🚀 本リリース実装済み機能

<br>

本リリースで実装した全機能（#A-1〜#I-6 / 70 ISSUE）の実装詳細をまとめています。<br>
ISSUE ごとの設計判断・実装ポイント・工夫は、以下の分割ドキュメントを参照してください。

<br>

👉 **[本リリース実装済み機能の詳細（docs/features.md）](docs/features.md)**

<br>

---

<br>

## 🔧 技術的な工夫

<br>

日付境界（AM4:00）・PDCA ロック・AI フォールバック設計・DB 整合性設計など、<br>
実装上の技術的な工夫の詳細をまとめています。

<br>

👉 **[技術的な工夫の詳細（docs/technical-notes.md）](docs/technical-notes.md)**

<br>

---

<br>

## 🧭 技術選定の理由

<br>

Render の無料プランで、**Redis も Background Worker も使えない**（Background Worker は最低 $7/月）という条件が、選定の出発点です。<br>
「PostgreSQL（Neon）1つで全部まかなう」ことを軸に、次のように選びました（ほかの候補と比べたものは、その候補も書いています）。詳しい経緯は [`docs/technical-notes.md`](docs/technical-notes.md) の番号を参照してください。

<br>

| 用途 | 選んだもの | 比べたもの | 選んだ理由 |
|:---|:---|:---|:---|
| DB | Neon（Serverless PostgreSQL） | Render の PostgreSQL | Render の無料 DB は90日で削除される。Neon は永続で無料。Render と同じ Oregon に置いて通信の時間を短くした（202） |
| バックグラウンドジョブ | GoodJob（`:async`・Puma の Worker の中で実行） | Sidekiq・Render の Background Worker | Sidekiq は Redis が必要。Worker は有料。GoodJob は PostgreSQL だけで動き、Web のプロセスの中でジョブを動かせる（9・235） |
| キャッシュ | Solid Cache | Redis | Redis を足さずに PostgreSQL だけでキャッシュできる（164） |
| リアルタイム通知（Turbo Stream） | solid_cable | Redis のアダプター | 同じく PostgreSQL だけで配信できる（51） |
| AI のレート制限 | `user_settings.last_ai_requested_at` のカラム | Redis（rack-attack 等） | 追加のインフラなし・費用 0 で、1分以内の重複リクエストを防げる（70） |
| AI 分析 | Gemini（失敗したら Groq に切り替え） | 1社だけを使う | どちらも無料枠で使える。片方が混雑・廃止しても分析が止まらない。モデル名は環境変数で変えられる（44・237） |
| スリープ対策 | 使う時間帯（毎日の朝と夜）だけ Google Apps Script で起こす | 外部監視で24時間起こす | 24時間起こすと Neon の無料枠（月 100 CU-時間）を使い切り、DB が止まった。見てもらう時間帯だけ起こす（230） |
| Linter | rubocop-rails-omakase（Rails 標準） | （ほかとは比べていない） | Rails が新しいアプリに最初から入れる設定をそのまま使った。CI の lint で違反があればマージしない。ルールを変えるときは `.rubocop.yml` に理由を書く |
| テスト | Minitest ＋ fixtures（Rails 標準） | （ほかとは比べていない） | Rails に最初から入っている仕組みをそのまま使った。カバレッジは SimpleCov、N+1 は Bullet で CI でも確かめる |

<br>

---

<br>

## 🛠️ 技術スタック

<br>

### バックエンド

<br>

| 技術 | バージョン | 用途 |
|:---|:---|:---|
| Ruby | 3.4.13 | プログラミング言語（3.4 系最新パッチ・Brakeman 8.1.1 が検出した CVE に対応） |
| Ruby on Rails | 8.1.4.1 | Web フレームワーク（7.2.3 からアップグレード・#I-3 でパッチ更新） |
| PostgreSQL | 16 | データベース |
| bcrypt | 3.1.7 系 | パスワードハッシュ化 |
| Puma | 7.2.5 | Web サーバー（#I-3 で 7.0 系 → 7.2.1、脆弱性対応で 7.2.3、その後 7.2.4・7.2.5 に更新） |

<br>

### 本リリース追加スタック（すべて導入済み）

<br>

| 技術 | 用途 | ISSUE | 状態 |
|:---|:---|:---|:---:|
| Neon Serverless Postgres | 永続無料 DB（Render 内蔵 DB の90日削除回避・Oregon・直接の接続） | #A-2 | ✅ 完了 |
| GoodJob 4.24.3 | バックグラウンドジョブ（AI分析・通知・ストリーク計算・:async モードで Puma の各 Worker の中で実行・スレッド 2・予定の時刻の順に取り出す） | #A-3 | ✅ 完了 |
| Resend | メール送信（パスワードリセット・週次レポート） | #A-4 #G-2 | ✅ 完了 |
| letter_opener_web | 開発環境メールプレビュー（Docker対応） | #A-4 #F-4 | ✅ 完了 |
| habit_templates マスタデータ | オンボーディング用習慣テンプレート（18件） | #A-5 | ✅ 完了 |
| OmniAuth Google | ソーシャルログイン（Google） | #F-1 | ✅ 完了 |
| OmniAuth LINE（omniauth-line-v2_1） | ソーシャルログイン（LINE） | #F-2 | ✅ 完了 |
| rack-attack 6.8 | ブルートフォース対策・レート制限（Redis不要・DB/メモリキャッシュ対応） | #F-5 | ✅ 完了 |
| LINE Messaging API（Net::HTTP） | プッシュ通知（Push Message・フォールバック設計） | #G-1 | ✅ 完了 |
| faraday | Gemini REST API / Groq API の HTTP 通信 | #D-2 | ✅ 完了 |
| Gemini API（gemini-3.5-flash-lite・環境変数 `GEMINI_MODEL` で変更可） | AI分析デフォルトプロバイダ（PMVV・週次振り返り） | #D-2 / #D-4 | ✅ 完了（#D-2）|
| Groq API（openai/gpt-oss-120b） | AI分析フォールバックプロバイダ | #D-2 / #D-4 | ✅ 完了（#D-2）|
| Solid Cache 1.0.10 | Redis不要のキャッシュ（ダッシュボード/グラフ/AI分析結果・単一DB構成） | #I-6 | ✅ 完了 |
| Solid Cable 3.0.12 | Redis不要の Action Cable アダプタ（DB ベース・cable.yml で primary と同一 DB を使用） | #I-6 | ✅ 完了 |
| Sentry（sentry-ruby / sentry-rails 7.3.0） | エラー監視・本番ログ基盤（Rails / AI / GoodJob / JS の例外を捕捉） | #I-5 | ✅ 完了 |
| acts_as_list | 習慣の並び替え | #B-6 | ✅ 完了 |
| Chart.js v4（UMDビルド） | グラフ可視化（折れ線・棒グラフ） | #H-4 | ✅ 完了 |
| bundler-audit | gem の既知脆弱性スキャン（`bundle exec bundle-audit`） | #I-3 | ✅ 完了 |
| cron-job.org ＋ GitHub Actions（workflow_dispatch） | Render 無料プランを夜の定期ジョブの前に起こす（`.github/workflows/wake_render.yml`） | 運用改善 | ✅ 完了 |
| Google Apps Script（時間主導トリガー） | 毎日 6:00〜9:30・19:30〜23:00 だけ、10分おきにアプリを起こす（スリープ対策） | 運用改善 | ✅ 完了 |
| 独自ドメイン（Cloudflare Registrar）＋ Resend | `mail.habitflow-arina.com` からメール送信（DKIM・SPF・DMARC を設定） | 運用改善 | ✅ 完了 |

<br>

### フロントエンド

<br>

| 技術 | 用途 |
|:---|:---|
| Hotwire（Turbo） | ページリロードなしの即時 UI 更新 |
| Hotwire（Stimulus） | 軽量な JavaScript コントローラー |
| Tailwind CSS | ユーティリティファーストの CSS フレームワーク |
| Importmap | Node.js 不要の JavaScript モジュール管理 |

<br>

### インフラ・開発環境

<br>

| 技術 | 用途 |
|:---|:---|
| Docker / Docker Compose | ローカル開発環境の統一 |
| Render（無料プラン） | 本番環境ホスティング（Web Service・Oregon） |
| Neon Serverless PostgreSQL | 本番環境データベース（永続無料・Oregon・直接の接続） |
| GitHub | バージョン管理・自動デプロイトリガー・CI（GitHub Actions：test / lint / scan_js / scan_ruby） |

<br>

### 開発補助ツール

<br>

| ツール | 用途 |
|:---|:---|
| Bullet | N+1 問題の自動検出（開発中は画面とログで知らせ、テストと CI では N+1 があると失敗にする） |
| SimpleCov | テストのカバレッジ（行・分岐）を測る |
| Brakeman | セキュリティ脆弱性の静的解析 |
| RuboCop | コーディング規約チェック（Rails が最初から入れる rubocop-rails-omakase をそのまま使用） |
| Capybara / Selenium | E2E テスト |
| rack-mini-profiler | ページのSQL数・実行時間をリアルタイム表示（development 環境のみ） |
| Dependabot | gem・Docker・GitHub Actions の依存を毎週監視し更新 PR を自動作成（GitHub 純正・無料） |

<br>

---

<br>

## 🗄️ データベース設計

<br>

### ER 図（2026年12月時点・アプリのテーブル）

<br>

GoodJob・Solid Cache・solid_cable のテーブルは、ライブラリが作るものなので省いています。カラムは主なものだけです（すべては `db/schema.rb`）。

<br>

```mermaid
erDiagram
  users ||--|| user_settings : "設定"
  users ||--o{ habits : "習慣"
  users ||--o{ habit_records : "記録"
  users ||--o{ tasks : "タスク"
  users ||--o{ weekly_reflections : "振り返り"
  users ||--o{ user_purposes : "目標(PMVV)"
  users ||--o| ai_user_profiles : "AI 用の傾向"
  users ||--o{ notification_logs : "通知の記録"
  users ||--o| password_reset_tokens : "再設定"
  users ||--o{ remember_tokens : "ログイン保持"
  users ||--o{ push_subscriptions : "プッシュ購読"
  habits ||--o{ habit_records : "日ごとの記録"
  habits ||--o{ habit_excluded_days : "やらない曜日"
  habits |o--o{ tasks : "関連する習慣"
  weekly_reflections ||--o{ weekly_reflection_habit_summaries : "習慣の結果の写し"
  weekly_reflections ||--o{ weekly_reflection_task_summaries : "タスクの結果の写し"
  habits |o--o{ weekly_reflection_habit_summaries : "元の習慣"
  tasks |o--o{ weekly_reflection_task_summaries : "元のタスク"
  weekly_reflections ||--o{ ai_analyses : "振り返りの分析"
  user_purposes ||--o{ ai_analyses : "目標の分析"

  users {
    string email "退会していない人の中で一意"
    string password_digest
    string provider "ログインの方法"
    datetime deleted_at "退会（論理削除）"
    datetime last_active_at
  }
  habits {
    string name
    integer measurement_type "チェック型 / 数値型"
    integer weekly_target
    integer current_streak
    datetime archived_at
    datetime deleted_at
  }
  habit_records {
    date record_date "AM4:00 区切り"
    boolean completed
    decimal numeric_value
    text memo
  }
  tasks {
    string title
    integer priority "Must / Should / Could"
    datetime scheduled_at "アラーム"
    boolean ai_generated
    datetime deleted_at
  }
  weekly_reflections {
    date week_start_date
    text direct_reason
    text background_situation
    text next_action
    integer mood
    datetime completed_at "PDCA ロックの解除"
  }
  weekly_reflection_habit_summaries {
    string habit_name "その週の写し"
    integer weekly_target
    decimal achievement_rate
  }
  user_purposes {
    text purpose
    text mission
    text vision
    text value
    integer analysis_state
  }
  ai_analyses {
    integer analysis_type
    text root_cause
    jsonb actions_json "提案"
    boolean is_latest
    string ai_model_name
  }
```

<br>

### 設計の意図

<br>

| 設計 | 理由 |
|:---|:---|
| `habit_records` に「ユーザー・習慣・日付」の一意制約 | 同じ日の記録が二重にできないことを DB で保証する。日付は AM4:00 区切りで決める |
| `weekly_reflections` に「ユーザー・週の始まり」の一意制約 | 1週間に振り返りは1つ。PDCA ロックの判定（先週の振り返りが完了しているか）を1件で決められる |
| 振り返りの結果を `*_summaries` に**写して**残す | あとで習慣の名前や目標を変えたり消したりしても、その週の振り返りの内容が変わらないようにする。元の習慣・タスクが消えたら `nullify`（写しは残る） |
| 習慣・タスク・ユーザーは `deleted_at` で論理削除 | 過去の記録や振り返りを壊さずに消せる。メールアドレスの一意制約は「退会していない人」だけに付け、退会後に同じアドレスで登録し直せる |
| `ai_analyses.is_latest` に部分一意インデックス | 最新の分析は1件に保ちつつ、過去の分析も消さずに残す |
| トークンは `token_digest`（ハッシュ）だけを保存 | パスワード再設定・ログイン保持のトークンが DB から漏れても、そのままでは使えない |
| ユーザーの設定を `user_settings` に分ける | 通知・お休みモード・AI の回数など、増え続ける設定を `users`（認証の情報）と分ける |
| ユーザーに属するデータは外部キーで `on_delete: :cascade` | ユーザーを物理削除したとき、持ち主のいないデータを残さない |
| キャッシュ・ジョブ・リアルタイム配信も同じ PostgreSQL | Redis を使わない（「技術選定の理由」を参照） |

<br>

### MVP 実装済みテーブル

<br>

| テーブル名 | 説明 |
|:---|:---|
| `users` | ユーザー情報・認証 |
| `habits` | 習慣（論理削除対応） |
| `habit_records` | 日次記録（AM4:00 基準・ユニーク制約） |
| `weekly_reflections` | 週次振り返り（ユニーク制約） |
| `weekly_reflection_habit_summaries` | 振り返り時点のスナップショット |

<br>

### 本リリース追加テーブル（#A-1 完了）

<br>

| テーブル名 | 説明 | 状態 |
|:---|:---|:---:|
| `habit_excluded_days` | 習慣ごとの除外曜日 | ✅ 追加済み |
| `tasks` | タスク管理（Must/Should/Could） | ✅ 追加済み |
| `ai_analyses` | AI分析結果 | ✅ 追加済み |
| `user_settings` | ユーザー設定 | ✅ 追加済み |
| `user_purposes` | PMVV目標管理 | ✅ 追加済み |
| `habit_templates` | オンボーディング用テンプレート | ✅ 追加済み |
| `notification_logs` | 通知送信履歴 | ✅ 追加済み |
| `push_subscriptions` | Web Push購読情報（将来用） | ✅ 追加済み |
| `password_reset_tokens` | パスワードリセット | ✅ 追加済み |

<br>

### 本リリース追加カラム（#H-4 完了）

<br>

| テーブル | 追加カラム | 目的 |
|:---|:---|:---|
| `user_settings` | `last_analytics_viewed_at` | グラフページの最終閲覧日時を記録し、Bottom Navigationの未確認AI分析バッジを訪問ベースでリセットするために使用 |

<br>

詳細は [`docs/er-diagram-mvp.md`](docs/er-diagram-mvp.md) および [`docs/database-schema-mvp.md`](docs/database-schema-mvp.md) を参照してください。

<br>

### 本リリース追加テーブル（#H-8 完了）

<br>

| テーブル名 | 説明 | 主な設計ポイント |
|:---|:---|:---|
| `ai_user_profiles` | ユーザー別パーソナライズAIプロファイル（1ユーザー1レコード） | user_id UNIQUE制約・jsonb `default: {}`・analyzed_at インデックス・`on_delete: :cascade` |

<br>

### 本リリース追加カラム（#H-9 完了）

<br>

| テーブル | 追加カラム | 目的 |
|:---|:---|:---|
| `user_settings` | `pmvv_banner_dismissed_at` | ダッシュボードのPMVV完了バナーを✖で閉じた日時。最新PMVV分析の `created_at` がこれより新しければバナーを再表示する（リロード後も✖まで残す永続表示の判定に使用） |
| `user_settings` | `reflection_banner_dismissed_at` | ダッシュボードの振り返り完了バナーを✖で閉じた日時。PMVVと同じ方式で永続表示を制御する（両バナーの挙動を統一） |

<br>

### 本リリース追加テーブル（#I-6 完了）

<br>

| テーブル名 | 説明 | 状態 |
|:---|:---|:---:|
| `solid_cache_entries` | Solid Cache のキャッシュ保存領域（Redis不要・Neon 内に作成・キーは `key_hash` のユニークインデックスで検索） | ✅ 追加済み |

<br>

### リリース後の追加テーブル・カラム（ログイン保持・AI分析状態）

<br>

| テーブル | 追加内容 | 目的 |
|:---|:---|:---|
| `remember_tokens`（新規） | `user_id`・`token_digest`（UNIQUE）・`expires_at`・`last_used_at` | ログイン保持用。1端末1行。トークンそのものではなく SHA-256 のハッシュだけを保存。ユーザー削除時は `on_delete: :cascade` |
| `users` | `auth_version`（integer・default 0） | ログイン世代番号。すべての端末のログイン保持解除・パスワードリセット・退会で +1 し、古い番号のセッションを無効化 |
| `weekly_reflections` | `ai_skipped_at`（datetime） | AI 分析をしなかった日時。「AI分析中」の誤表示を防ぐ判定に使用 |

<br>

---

<br>

## 🚀 開発環境セットアップ

<br>

### 前提条件

<br>

以下がインストールされていることを確認してください。

<br>

| ツール | バージョン | 確認コマンド |
|:---|:---|:---|
| Docker Desktop | 24.0 以上 | `docker --version` |
| Docker Compose | 2.20 以上 | `docker compose version` |
| Git | 任意 | `git --version` |

<br>

### 手順

<br>

**① リポジトリのクローン**

<br>

```bash
git clone https://github.com/KK-arina/runteq_graduation_project.git
cd runteq_graduation_project
```

<br>

**② Docker コンテナの起動**

<br>

```bash
docker compose up
```

<br>

初回起動時は以下が自動実行されます（数分かかります）。

- Ruby イメージのダウンロード
- PostgreSQL イメージのダウンロード
- `bundle install`（Gem のインストール）
- Tailwind CSS のビルド

<br>

**③ データベースの作成とマイグレーション**

<br>

```bash
# 別のターミナルで実行（コンテナ起動中に行う）

# データベースを作成する
# db:create → config/database.yml の設定を元に development / test 用DBを作成する
docker compose exec web bin/rails db:create

# マイグレーションを実行する
# db:migrate → db/migrate/ 内の未実行ファイルを順番に適用してテーブルを作成する
docker compose exec web bin/rails db:migrate
```

<br>

**④ サンプルデータの投入（任意）**

<br>

```bash
# db:seed → db/seeds.rb を実行してデモ用のサンプルデータを投入する
# 実行後は test@example.com / password でログインできます
docker compose exec web bin/rails db:seed
```

<br>

**⑤ 動作確認**

<br>

ブラウザで http://localhost:3000 にアクセスしてランディングページが表示されれば成功です。

<br>

**⑥ コンテナの停止**

<br>

```bash
# Ctrl+C で停止（フォアグラウンド起動の場合）
# または別ターミナルで以下を実行
docker compose down
```

<br>

---

<br>

## 💻 開発コマンド一覧

<br>

### 基本操作

<br>

```bash
# コンテナ起動
docker compose up

# コンテナ停止
docker compose down

# コンテナ起動（バックグラウンド実行）
docker compose up -d
```

<br>

### Rails コマンド

<br>

```bash
# ⚠️ Rails コマンドは必ず「docker compose exec web」を先頭に付けて実行する
# 理由: コンテナ内の Ruby/Rails 環境を使用するため
#       「docker compose run」は一時コンテナを作成するため非推奨

# Rails コンソール（データの確認・操作に使用）
docker compose exec web bin/rails console

# マイグレーション実行
docker compose exec web bin/rails db:migrate

# マイグレーションのロールバック（直前のマイグレーションを取り消す）
docker compose exec web bin/rails db:rollback

# テスト実行（全テスト）
docker compose exec web bin/rails test

# テスト実行（特定ファイルのみ）
docker compose exec web bin/rails test test/models/user_test.rb
```

<br>

### Tailwind CSS

<br>

```bash
# 手動ビルド（CSSファイルを生成する）
docker compose exec web bin/rails tailwindcss:build

# 監視モード（ファイル変更を検知して自動ビルドする）
# ふだんは docker compose up で Procfile.dev の tailwindcss:watch[always] が自動で動く
docker compose exec web bin/rails tailwindcss:watch
```

<br>

### データベース操作

<br>

```bash
# データベースを削除して再作成（テーブル定義をリセットしたい場合）
docker compose exec web bin/rails db:reset

# テスト用データベースを最新の状態に更新
docker compose exec web bin/rails db:test:prepare

# 今の DB の構造を db/schema.rb に書き出す（ファイルが変わるので、意図しない差分はコミットしない）
docker compose exec web bin/rails db:schema:dump
```

<br>

### ログ確認

<br>

```bash
# Rails サーバーのログをリアルタイムで確認する
docker compose logs -f web

# データベースのログを確認する
docker compose logs -f db
```

<br>

---

<br>

## 📱 使い方ガイド（簡易版）

<br>

詳細は [`docs/user_guide.md`](docs/user_guide.md) を参照してください。

<br>

### 基本的な使い方の流れ

<br>

```
【毎日】5〜15分
  ↓
ダッシュボードを開く
  ↓
今日の習慣にチェックを入れる（自動保存）
  ↓
進捗率が自動更新される

【日曜夜】30〜60分
  ↓
週次振り返りページを開く
  ↓
今週の達成結果を確認する
  ↓
振り返りコメントを入力して完了する
  ↓
PDCAロックが解除される → 来週も習慣を追加・管理できる
```

<br>

### デモアカウント

<br>

| 項目 | 内容 |
|:---|:---|
| メールアドレス | `test@example.com` |
| パスワード | `password` |

<br>

> ⚠️ デモアカウントは公開環境です。個人情報は入力しないでください。

<br>

---

<br>

## 🙅 入れなかった機能・やらないと決めたこと

<br>

| やらないこと | 理由 | 代わりにしたこと |
|:---|:---|:---|
| 24時間起こしておく（常時起動） | Neon の無料枠を使い切り、DB が止まった（2026年10月） | 毎日 6:00〜9:30・19:30〜23:00 だけ起こす。夜の定期ジョブの前は GitHub Actions で起こす（205・230・239） |
| Redis・Sidekiq・Background Worker | Render の無料プランでは使えない・有料 | GoodJob・Solid Cache・solid_cable を PostgreSQL だけで動かす |
| GoodJob の LISTEN/NOTIFY | 同じプロセスで登録したジョブはすぐ動き、ほかは30秒ごとに拾われるので、通知がなくても遅れない。接続を1つ持ち続けずに済む | `enable_listen_notify = false`（204） |
| Gemini の思考の深さ（`thinkingLevel`）の指定 | モデルの既定値で十分な結果が出ている。変える量を最小にする | 既定値のまま使う（237） |
| Neon の自動バックアップ（有料プラン） | ポートフォリオの規模では費用に見合わない | Docker の `pg_dump` で手動バックアップ（[`docs/logging_and_backup.md`](docs/logging_and_backup.md)） |

<br>

---

<br>

## ⚠️ 既知の制限事項

<br>

### 本リリースで実装した主要機能（MVP からの拡張）

<br>

MVP 段階で「未実装」としていた機能は、本リリースですべて実装完了しました。

<br>

| 機能 | 状態 | 対応 ISSUE |
|:---|:---|:---|
| タスク管理（Must/Should/Could・基本CRUD） | ✅ 実装済み | #C-1〜#C-7 |
| AI 分析連携（PMVV・週次振り返りの自動分析） | ✅ 実装済み | #D-2 / #D-4 |
| パスワードリセット（Resend メール送信） | ✅ 実装済み | #F-4 |
| オンボーディング（初回ガイド・習慣テンプレート選択・PMVV入力） | ✅ 実装済み | #D-7 / #H-5 |
| グラフ・チャート表示（Chart.js 進捗分析） | ✅ 実装済み | #H-4 |
| 数値型習慣（冊数・時間・km等） | ✅ 実装済み | #B-1 |
| 除外日設定（習慣ごとに実施しない曜日を設定） | ✅ 実装済み | #B-2 |
| 習慣のアーカイブ・ストリーク・カラー/アイコン並び替え | ✅ 実装済み | #B-3 / #B-4 / #B-6 |
| ソーシャルログイン（Google / LINE） | ✅ 実装済み | #F-1 / #F-2 |
| LINE / メール通知・週次レポート | ✅ 実装済み | #G-1 / #G-2 |
| CSV エクスポート | ✅ 実装済み | #G-5 |
| 危機介入（セーフティ）機能 | ✅ 実装済み | #D-5 |

<br>

### インフラ・環境制限

<br>

| 制限 | 内容 | 対策 |
|:---|:---|:---|
| Render 無料プランのスリープ | 15分間アクセスがないと起動に30〜60秒かかる | 毎日 6:00〜9:30・19:30〜23:00 だけ、10分おきに起こす。それ以外の時間はスリープを許容する。夜の定期ジョブの前は GitHub Actions で起こす（下記「スリープ対策」参照） |
| Neon 無料プランの Compute 上限 | 1プロジェクトあたり月 100 CU-時間（0.25 CU で約400時間）。使い切ると次の請求期間まで DB が停止し、全ページが表示できなくなる | Compute を **0.25 CU 固定**（自動拡大なし）にし、起こす時間を朝と夜に限ることで、月 約 62 CU-時間の見込みに収める |
| コールドスタート直後の画面遷移 | スリープ復帰中は Turbo の画面遷移が 503 や通信断（`Failed to fetch`）になることがある | 503 は同じ URL で60秒に1回だけ通常遷移で再試行（無限リロード防止）。通信断は Turbo 標準のフルリロードに任せ、Sentry にはエラーオブジェクトの同一性で判定して送らない（`app/javascript/application.js`） |
| 自動バックアップなし | Neon 無料プランには自動バックアップがない | Docker の `pg_dump` で手動でバックアップを取る（[`docs/logging_and_backup.md`](docs/logging_and_backup.md)）。本格的に運用するときは有料プランへ移行する |
| GoodJob Worker 非対応 | Render Free プランは Background Worker が利用不可（最低$7/月） | :async モードで Puma の各 Worker の中でジョブを実行。fork の前に止め、Worker の起動後に起こし直す（technical-notes の 235） |
| メール送信 | Resend によるメール送信基盤を構築済み（#A-4完了） | パスワードリセット（#F-4）・週次レポート（#G-2）・タスクアラーム（#C-5）で実装済み |

<br>

### 💡 スリープ対策（毎日の朝と夜だけ起こす）

<br>

**以前の失敗（2026年10月）**<br>
外部監視サービス（UptimeRobot）で `/up` に5分ごとにアクセスして常時起動したところ、**Neon 無料プランの Compute 上限（月 100 CU-時間）を使い切り、DB が停止する障害**が起きました。

<br>

| 原因 | 内容 |
|:---|:---|
| GoodJob の定期ポーリング | GoodJob（:async モード）はアプリが起きている間、定期的に DB を確認する。Render を常時起動すると Neon も24時間休めなくなる |
| `/up` でも DB にアクセス | `/up` 自体は DB を使わないが、rack-attack が Rails.cache（Solid Cache ＝ Neon）を使うため、監視アクセスのたびに DB に触れていた |
| Compute の自動拡大 | 「0.25 ↔ 2 CU」の自動拡大設定だと、負荷時に大きなサイズで動き、枠を早く消費する |

<br>

**今の方針（方針 B・2026年12月〜）**<br>
・使い方（朝にその日やることを見る・夜にできたかを確かめる）に合わせて、**毎日 6:00〜9:30 と 19:30〜23:00 だけ**、Google Apps Script の時間主導トリガーで 10分おきに `/up` を叩く（開発者のアカウントにだけ設定。2026年12月12日に平日 9:00〜19:00 から変更）<br>
・それ以外の時間はスリープを許容する。夜の定期ジョブ（0:00・0:05・4:05・4:10・月曜 9:00 の週次レポート）の前は、cron-job.org から GitHub Actions の `wake_render.yml` を起動して起こす（technical-notes の 205）。起きずに抜けたジョブは、次に起きたときに12時間前までさかのぼって登録する（243）<br>
・Neon の Compute は **0.25 CU 固定**。Neon の使用量は月 約 62 CU-時間の見込みで、無料枠（100 CU-時間）に収まる<br>
・月の半ばに Neon の Usage（Compute の CU-時間）を確認する

<br>

> ⚠️ 起こす時間を広げるときは、Neon の使用量を試算してから変えること（詳細は [`docs/operations.md`](docs/operations.md) と technical-notes の 230）。

<br>

### 仕様上の注意点

<br>

| 項目 | 仕様 |
|:---|:---|
| 日付の切り替え基準 | 深夜 **AM4:00** を1日の境界とする（例: AM3:59 は前日として記録） |
| PDCA ロックの発動タイミング | **月曜 AM4:00** 以降に前週の振り返りが未完了の場合にロックされる |
| 振り返り入力可能期間 | 今週の振り返りは日曜 AM4:00 以降に記録できる（振り返りの一覧はいつでも開ける）。ロックの解除には、先週の振り返りの完了が必要 |
| 習慣の削除 | 論理削除（実データは残る）のため完全な削除はできない |
| ログイン保持 | 端末（ブラウザ）ごとに保持する。iPhone のホーム画面アプリ（PWA）は Safari とは別に Cookie を保存するため、それぞれでログインが必要 |
| AI 分析の待ち時間 | 振り返り完了から30分たっても AI 分析の結果が無い場合は「分析中」ではなく「結果を用意できませんでした」と表示する |

<br>

### AI 分析は外部 API に依存

<br>

AI 分析（PMVV・週次振り返り）はメインで Gemini API、フォールバックで Groq API を使用しています。<br>
両プロバイダが同時に障害・レート制限・モデル廃止となった場合、分析が完了しないことがあります。<br>
Groq のモデル名は環境変数 `GROQ_MODEL` で切り替え可能にしており、モデル廃止時に迅速に対応できます。

<br>

---

<br>

## 🔒 セキュリティ対策

<br>

| 対策 | 実装内容 |
|:---|:---|
| CSRF 対策 | Rails 標準の `authenticity_token` + ログイン時 `reset_session`。古い画面から送信したときは、画面を読み込み直して案内を出す（technical-notes の 229） |
| XSS 対策 | ERB の自動 HTML エスケープ・Content Security Policy（CSP）設定 |
| SQL インジェクション対策 | Active Record のプレースホルダー使用（生 SQL なし） |
| Strong Parameters | `params.permit()` で許可するパラメータを明示 |
| セッション管理 | `httponly: true` / `secure: true`（本番）/ `same_site: :lax` |
| ログイン保持（Remember me） | Cookie には推測できないトークンのみを `cookies.encrypted` で保存し、DB にはハッシュ（SHA-256）だけを保存。改ざん・期限切れ・退会済みでは自動ログインせず、自動ログイン時も `reset_session` でセッション固定攻撃を防止 |
| 全端末のログアウト | `users.auth_version`（ログイン世代番号）でセッションを一括無効化。パスワードリセット・退会時に自動実行 |
| DB 負荷への配慮 | ログイン保持期間の延長は1日1回まで（アクセスごとに DB へ書き込まない） |
| 認可制御 | `current_user.habits.find` で他ユーザーのデータへのアクセスを遮断 |
| エラーメッセージ設計 | I18n（`ja.yml`）でメッセージを管理。重複メール時は存在を推測されにくい文言に変更 |
| ログに残さない項目 | パスワード・トークン・OAuth の `code` / `state`・振り返りなどの入力内容は `filter_parameters` で `[FILTERED]` にする（technical-notes の 210・220）。メールのジョブの引数（パスワードリセットのトークン）も `ActionMailer::MailDeliveryJob.log_arguments = false` で書かない（2026年12月）。画面の自動更新の署名つきの名前も、Action Cable のログを警告以上にして書かない（245）。 |
| メールバリデーション | 最大255文字制限・DB レベルの UNIQUE 制約で二重防御 |
| 静的解析（Brakeman） | CI の scan_ruby で Brakeman を実行し、警告 0 件を維持（#I-2）。手元では `docker compose exec web bin/brakeman --no-pager` |
| OmniAuth CSRF 対策 | `omniauth-rails_csrf_protection` により認証開始（`/auth/:provider`）を POST + トークン必須に |
| AI編集のアクセス制御 | `session[:ai_context_*]`（暗号化 Cookie）で対象を検証し URL 改ざんを防止 |
| CSV ダウンロードの署名 | `MessageVerifier` 署名 + 有効期限 + 所有者照合の三重防御 |
| 依存関係の継続監視 | GitHub Dependabot による自動更新 PR（gem・Docker・GitHub Actions）＋`Dependabot alerts` / `security updates`。手元では `bundle exec bundle-audit check --update` |

<br>

---

<br>

## 📁 プロジェクト構成

<br>

本リリースで肥大化したため、各ファイルの詳細な実装履歴は [`docs/features.md`](docs/features.md) に分割しました。<br>
ここでは全体像を把握するための「地図」として、主要なディレクトリ構成を示します。

<br>

```
habitflow/
├── app/
│   ├── controllers/          # 認証・習慣・タスク・振り返り・PMVV・グラフ・設定・CSV 等の各コントローラ
│   │   └── concerns/
│   │       └── remember_login.rb    # ログイン保持（log_in / log_out / 自動ログイン）
│   ├── models/               # user / habit / habit_record / task / ai_analysis / user_purpose 等
│   │   └── concerns/
│   │       └── crisis_detector.rb   # #D-5: 危機ワード検出モジュール
│   ├── services/             # ビジネスロジック（下記が主なもの）
│   │   ├── ai_client.rb                      # Gemini / Groq フォールバック・エラー通知
│   │   ├── notification_service.rb           # LINE / メール通知の振り分け
│   │   ├── line_notification_service.rb      # LINE Messaging API 送信
│   │   ├── weekly_reflection_complete_service.rb  # 振り返り確定・AI分析ジョブ起動
│   │   ├── csv_export_service.rb             # CSV 生成
│   │   └── user_destroy_service.rb           # 退会処理（論理削除・匿名化）
│   ├── jobs/                 # GoodJob 非同期処理
│   │   ├── application_job.rb                # 共通リトライ設定（retry_on / discard_on）
│   │   ├── weekly_reflection_analysis_job.rb # 週次振り返り AI 分析
│   │   ├── purpose_analysis_job.rb           # PMVV AI 分析
│   │   ├── task_alarm_job.rb                 # タスクアラーム通知
│   │   ├── weekly_report_job.rb              # 週次レポートメール
│   │   └── （ストリーク計算・各種リセットバッチ 等）
│   ├── mailers/              # Resend 経由のメール送信（アラーム・週次レポート・パスワードリセット・CSV完了）
│   ├── javascript/
│   │   └── controllers/      # Stimulus コントローラ（即時保存・モーダル・音声入力・グラフ・ポーリング 等）
│   └── views/                # 各画面・パーシャル・メールテンプレート
├── config/
│   ├── routes.rb
│   ├── database.yml          # 開発/テスト/本番を分離（本番は Neon の DATABASE_URL・max_connections の計算）
│   ├── puma.rb               # Puma（cluster mode・GoodJob を fork の前後で止めて起こし直す）
│   ├── cable.yml / cache.yml # solid_cable / solid_cache（Redis 不要構成）
│   ├── initializers/         # sentry / omniauth / resend / rack_attack / good_job / CSP 等
│   ├── locales/              # ja.yml（日本語）/ en.yml
│   └── environments/
├── db/
│   ├── migrate/              # MVP + 本リリース(#A-1〜)のマイグレーション
│   ├── seeds.rb              # 司令塔（テンプレート + デモを分割呼び出し）
│   ├── seeds/                # habit_templates.rb（全環境）/ demo_data.rb（開発限定・破壊的）
│   ├── schema.rb / cable_schema.rb
│   └── explain_analyze_audit.sql   # #A-6: インデックス監査用 SQL
├── docs/                     # ★ ドキュメント（README から分割）
│   ├── README.md             # ドキュメント一覧（このフォルダの目次）
│   ├── features.md           # 本リリース実装済み機能の詳細（ISSUE 別）
│   ├── technical-notes.md    # 技術的な工夫の詳細
│   ├── lessons-learned.md    # 開発を通じて得た教訓
│   ├── architecture.md       # 設計・技術実装ノート
│   ├── development.md        # 開発進捗ログ
│   ├── operations.md         # 運用・デプロイ記録
│   ├── logging_and_backup.md # ログ確認・バックアップ手順
│   ├── database-schema-mvp.md / er-diagram-mvp.md  # DB 設計書・ER 図
│   ├── user_guide.md / demo_scenario.md / known_issues.md / mvp_review_issue.md  # 利用ガイド・MVP 関連
│   ├── archive/
│   │   └── mvp-verification.md   # MVP 期の検証記録（旧 Issue #7/#9/#37/#39 を統合）
│   └── screenshots/          # スクリーンショット（PC / スマホ）
├── public/
│   └── sentry/               # #I-5: Sentry Browser SDK（self-host）
├── vendor/
│   └── javascript/           # #H-4: Chart.js UMD ビルド（依存内包）
├── test/                     # models / controllers / services / jobs / mailers / integration（詳細は「🧪 テスト」参照）
├── .github/
│   ├── dependabot.yml        # gem・Docker・GitHub Actions の依存を毎週監視し更新 PR を自動作成
│   └── workflows/
│       ├── ci.yml            # CI（test / lint / scan_js / scan_ruby）
│       └── wake_render.yml   # 夜の定期ジョブの前に Render を起こす（cron-job.org から起動）
├── .env.example              # 環境変数のテンプレート（実際の値は .env に記載しコミットしない）
├── .ruby-version             # Ruby 3.4.13
├── Dockerfile / Dockerfile.dev / docker-compose.yml
├── Procfile.dev              # 開発用（web と tailwindcss:watch[always]）
├── render.yaml               # 本番インフラ構成（Render）
├── Gemfile / Gemfile.lock
└── README.md
```

<br>

> 💡 各ファイルの詳細な変更履歴・実装ポイントは [`docs/features.md`](docs/features.md)、<br>
> 技術的な工夫は [`docs/technical-notes.md`](docs/technical-notes.md) を参照してください。

<br>

---

<br>

## 🧪 テスト

<br>

### テスト実行

<br>

```bash
# 全テストを実行する
# 実行時間: 約30〜60秒
docker compose exec web bin/rails test
```

<br>

### 現在のテスト状況

<br>

```
1127 runs, 3232 assertions, 0 failures, 0 errors, 0 skips

```

<br>

### カバレッジと N+1 の検出

<br>

| 項目 | 内容 |
|:---|:---|
| カバレッジ（SimpleCov） | 行 83.54%（2761 / 3305）・分岐 67.70%（717 / 1059）（2026年12月導入時）。テストのあとに `coverage/index.html` ができる |
| N+1（Bullet） | 統合テストのリクエストで N+1 があると、そのテストが失敗する（CI でも止まる）。導入時は 0 件 |

<br>

### テストファイル構成

<br>

実在する全テストをカテゴリ別に整理しています（1ファイル1行）。<br>
各テストの追加・変更履歴は [`docs/features.md`](docs/features.md) の ISSUE 別記録を参照してください。

<br>

#### モデル（`test/models/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `user_test.rb` | ユーザー認証・バリデーション・OAuth（Google/LINE）ユーザー対応 |
| `habit_test.rb` | 習慣管理・論理削除・週次進捗計算 |
| `habit_record_test.rb` | 日次記録・AM4:00 境界値・numeric_value バリデーション・Service 経由保存 |
| `habit_progress_test.rb` | 週次進捗・達成率計算 |
| `habit_excluded_day_test.rb` | 除外日バリデーション・UNIQUE 制約・達成率計算 |
| `habit_streak_test.rb` | ストリーク計算・longest_streak 保護・除外日・お休みモード・AM4:00 境界 |
| `habit_archive_test.rb` | アーカイブ scope・archive!/unarchive!・状態ガード |
| `habit_sort_test.rb` | カラー・アイコンバリデーション・acts_as_list 並び順 |
| `habit_record_memo_test.rb` | memo バリデーション・has_memo? |
| `numeric_habit_achievement_test.rb` | 数値型達成率の境界値（floor / round2 の2経路） |
| `task_test.rb` | Task enum・バリデーション・スコープ・状態遷移（toggle/archive）・soft_delete |
| `weekly_reflection_test.rb` | 週次振り返り・complete!・必須フィールド・気分スコア |
| `weekly_reflection_habit_summary_test.rb` | 習慣スナップショット・数値型対応 |
| `weekly_reflection_task_summary_test.rb` | タスクスナップショット・UNIQUE 制約・by_priority |
| `ai_analysis_test.rb` | AI 分析結果・input_snapshot JSONB スキーマバリデーション・is_latest |
| `user_purpose_test.rb` | PMVV・analysis_state enum・version 検証・active_for/current_for |
| `user_setting_test.rb` | ユーザー設定・AI レート制限・通知設定 |
| `notification_log_test.rb` | 通知ログ・record_success/record_failure |
| `password_reset_token_test.rb` | トークン生成・検証・期限切れ・多重発行防止（token_digest） |
| `remember_token_test.rb` | ログイン保持トークンの発行・ハッシュ照合・期限切れ・端末数上限・期限の延長（1日1回） |
| `weekly_reflection_ai_status_test.rb` | AI 分析状態（分析中／AIなしで完了／30分経過）の判定 |
| `concerns/crisis_detector_test.rb` | 危機ワード検出・誤検出ガード・両モデル対応 |
| `user_admin_test.rb` | 管理者の判定（`ADMIN_EMAILS`・大文字小文字・LINE ログインと退会済みは対象外） |
| `user_countable_test.rb` | 集計の対象（退会済み・予約ドメイン・管理者を外す） |
| `user_last_active_test.rb` | 最終利用日時を1日1回だけ記録する |

<br>

#### コントローラー（`test/controllers/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `dashboards_controller_test.rb` | ダッシュボード表示・Empty State・タスク達成率 |
| `habits_controller_test.rb` | 習慣 CRUD・ロックチェック |
| `habits_archive_controller_test.rb` | アーカイブ一覧・archive/unarchive・他ユーザー防止 |
| `habits_menu_controller_test.rb` | ⋯メニュー・モーダル・削除/アーカイブ・ロック状態 |
| `habits_sort_controller_test.rb` | 並び替え保存・不正 ID の安全処理 |
| `habits_ai_edit_controller_test.rb` | AI 経由習慣編集・アクセス制御・measurement_type 変更不可 |
| `habit_records_controller_test.rb` | 日次記録の即時保存・Turbo Stream 応答 |
| `tasks_controller_test.rb` | タスク CRUD・完了/アーカイブ・Strong Parameters・Empty State |
| `tasks_ai_edit_controller_test.rb` | AI 経由タスク編集・アクセス制御・優先度変更不可 |
| `weekly_reflections_controller_test.rb` | 振り返り作成・AI 提案確定・ディープリンク |
| `weekly_reflections_ai_limit_test.rb` | AI コスト上限・上限時スキップ・AI なし続行 |
| `user_purposes_controller_test.rb` は存在しない（PMVV は統合テスト pmvv_analysis_flow_test.rb で検証） | — |
| `onboardings_controller_test.rb` | オンボーディング各ステップ・完了・スキップ・ガード |
| `sessions_controller_test.rb` | ログイン・ディープリンク・オープンリダイレクト防止 |
| `terms_agreement_controller_test.rb` | 利用規約同意ページ・ガード |
| `password_resets_controller_test.rb` | パスワードリセット・メール列挙攻撃防止・OAuth 非送信 |
| `settings_controller_g6_test.rb` | プロフィール編集・タイムゾーン・LINE 連携解除 |
| `user_settings_controller_test.rb` | 通知設定・保存・LINE 未連携バナー |
| `user_settings_rest_mode_test.rb` | お休みモード開始/停止・バリデーション・バナー |
| `analytics_controller_test.rb` | グラフページ・Empty State・N+1 対策 |
| `csv_exports_controller_test.rb` | CSV エクスポート・data-turbo 切替 |

<br>

#### サービス（`test/services/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `ai_client_test.rb` | Gemini/Groq フォールバック・全プロバイダ失敗時の Sentry 通知（#I-4） |
| `application_record_with_transaction_test.rb` | with_transaction のロールバック動作 |
| `weekly_reflection_complete_service_test.rb` | 振り返り完了フロー・トランザクション・AI ジョブ起動 |
| `weekly_reflection_complete_service_crisis_test.rb` | 危機時のジョブ抑制・crisis_detected 記録 |
| `habit_record_save_service_test.rb` | 記録保存・recalc-on-save（ストリーク再計算） |
| `csv_export_service_test.rb` | CSV 生成（UTF-8 BOM・CRLF） |
| `csv_download_token_service_test.rb` | 署名付きダウンロードトークン |
| `line_notification_service_test.rb` | LINE 送信成功/失敗・エラー処理・メッセージ形式 |
| `notification_service_test.rb` | LINE/メール振り分け・独立制御・上限スキップ |
| `user_destroy_service_test.rb` | 退会・個人情報匿名化・統計保持・同一メール再登録 |
| `user_context_builder_service_test.rb` | AI プロファイル生成・stale?・ジョブエンキュー |
| `admin_usage_stats_service_test.rb` | 管理画面の集計（登録者数・ファネル・週ごとの推移） |
| `admin_user_list_service_test.rb` | 管理画面のユーザー一覧（絞り込み・ページ送り） |

<br>

#### ジョブ（`test/jobs/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `weekly_reflection_analysis_job_test.rb` | 週次振り返り AI 分析・再エンキュー・上限スキップ・discard_on |
| `purpose_analysis_job_test.rb` | PMVV AI 分析・再エンキュー・failed 確定・JSON パース失敗処理 |
| `task_alarm_job_test.rb` | アラーム通知・スキップ条件・ログ記録 |
| `weekly_report_job_test.rb` | 週次レポート送信・無効/退会ユーザー除外 |
| `monthly_ai_count_reset_job_test.rb` | 月次 AI カウントリセット・月初判定・境界値 |
| `rest_mode_expiry_job_test.rb` | お休みモード期限切れ自動解除 |
| `csv_export_job_test.rb` | 非同期 CSV 生成→メール送信・email 未設定スキップ |
| `streak_calculation_job_ignored_order_test.rb` | `find_each` で並び順が無視されないこと（`reorder(nil)`） |

<br>

#### メイラー（`test/mailers/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `task_mailer_test.rb` | アラーム通知メールの件名・宛先・送信元 |
| `weekly_report_mailer_test.rb` | 週次レポートメール（振り返りあり/なし/習慣なし） |
| `test_mailer_test.rb` | メール送信基盤の動作確認 |
| `application_mailer_test.rb` | 送信元（独自ドメイン `no-reply@mail.habitflow-arina.com`） |
| `reserved_domain_interceptor_test.rb` | 予約ドメイン（`example.com` など）宛てのメールを止める |

<br>

#### 統合・E2E（`test/integration/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `user_auth_flow_test.rb` / `user_registration_test.rb` / `user_login_test.rb` | 登録→ログイン→ログアウトのフロー |
| `omniauth_login_flow_test.rb` | OmniAuth（Google/LINE）コールバック→セッション→遷移・「ログインしたままにする」の引き継ぎ |
| `remember_login_email_test.rb` | ログイン保持（チェックあり/なし・自動ログイン・改ざん/期限切れ Cookie の拒否・ログアウト） |
| `remember_login_settings_test.rb` | 設定画面の端末/全端末解除・パスワードリセット・退会での無効化 |
| `habit_form_accessibility_test.rb` / `settings_accessibility_test.rb` / `habit_record_accessibility_test.rb` / `ai_limit_modal_accessibility_test.rb` | ラベル関連付け・fieldset/legend・aria-pressed・id 重複・dialog 属性 |
| `weekly_reflection_ai_status_test.rb` | 「AIなしで完了」でジョブを登録しない・気分スコア保存・一覧/ダッシュボードのバナー切り替え |
| `habit_full_flow_test.rb` / `habit_creation_test.rb` / `habit_management_test.rb` / `habit_deletion_test.rb` | 習慣の作成・管理・削除フロー |
| `habit_daily_record_test.rb` / `habit_record_instant_save_test.rb` | 日次記録・即時保存フロー |
| `numeric_habit_flow_test.rb` | 数値型習慣の記録→進捗→ダッシュボード表示 |
| `memo_flow_test.rb` | メモ保存・部分更新・バリデーション |
| `weekly_reflection_flow_test.rb` / `weekly_reflection_create_test.rb` / `weekly_reflection_index_test.rb` | 振り返り作成・一覧・詳細フロー |
| `pdca_lock_test.rb` / `pdca_lock_flow_test.rb` | PDCA ロック発動→解除→習慣作成 |
| `pmvv_analysis_flow_test.rb` | PMVV create/危機/update/apply_proposals フロー |
| `dashboard_test.rb` | ダッシュボード表示 |
| `rack_attack_test.rb` | ブルートフォース対策（throttle） |
| `sentry_initialization_test.rb` / `sentry_browser_test.rb` | Sentry 疎通・404 除外・JS バンドル配置 |
| `solid_cache_store_test.rb` / `i6_cache_behavior_test.rb` | Solid Cache のキャッシュ動作 |
| `error_cases_test.rb` | 404・認可エラー・他ユーザーアクセス防止 |
| `production_final_check_test.rb` / `final_check_additional_test.rb` | 本番環境最終動作確認 |
| `admin_access_test.rb` / `admin_dashboard_test.rb` / `admin_users_test.rb` / `admin_nav_link_test.rb` | 管理画面に入れる人・入れない人（404・403）・集計・ユーザー一覧・ヘッダーのリンク |
| `last_active_tracking_test.rb` | 最終利用日時の記録 |
| `ai_throttle_release_test.rb` | 保存に失敗したときに AI の連打防止を元に戻す |
| `filter_parameter_logging_test.rb` | 入力内容・OAuth の `code` / `state` をログに残さない |
| `privacy_page_test.rb` | プライバシーポリシーの記載（利用状況の集計・Sentry・LINE 通知・設定ページからの退会） |
| `stale_csrf_token_test.rb` / `logout_stale_token_test.rb` | 古い画面からの送信（CSRF）の案内・古い画面からのログアウト |
| `pwa_home_screen_test.rb` / `dashboard_install_banner_test.rb` | ホーム画面に追加（PWA）・ダッシュボードの案内バナー |
| `lazy_loaded_libraries_test.rb` / `stimulus_controller_imports_test.rb` / `inline_link_underline_test.rb` | ライブラリの読み込み・コントローラーの import・文中リンクの下線（Lighthouse） |
| `sentry_defer_loading_test.rb` / `sentry_source_map_test.rb` / `sentry_settings_test.rb` | Sentry の defer 読み込み・ソースマップ・Sentry 7 の設定（個人の情報を集めない・Logs に送らない） |
| `missing_javascript_file_test.rb` | 存在しない `.js` の URL が 500 にならない |
| `active_storage_config_test.rb` | 画像変換（variant）を使わない設定 |
| `good_job_cron_config_test.rb` / `good_job_threads_config_test.rb` / `good_job_dequeue_sort_config_test.rb` | GoodJob の cron（クラスの存在・`Asia/Tokyo`・抜けた分の登録し直し・古い記録の片づけ）・スレッド数と DB の接続数・ジョブを取り出す順番（scheduled_at） |
| `puma_config_test.rb` | Puma の cluster mode と GoodJob の fork 前後の処理 |
| `wake_render_workflow_test.rb` | `wake_render.yml` の設定（API と手動でだけ起動・権限なし・打ち切り・起こし続ける時間・429 のときの待ち時間） |
| `rack_mini_profiler_config_test.rb` | rack-mini-profiler の設定（require の名前が実在する・`initialize!` を呼ぶ） |

<br>

#### チャンネル・ヘルパー（`test/channels/`・`test/helpers/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `application_cable/connection_test.rb` | 画面の自動更新の接続（ログイン中だけつながる・未ログイン・退会・古いセッションは断る） |
| `admin/users_helper_test.rb` | 管理画面のメールアドレスの伏せ字（`@` より前を1文字だけ残す・LINE ログインは表示なし） |

<br>

#### DB インデックス監査（`test/db/`）

<br>

| ファイル | 内容 |
|:---|:---|
| `index_audit_test.rb` | インデックス・UNIQUE 制約の存在確認（#A-6） |

<br>

> 💡 フィクスチャ（`test/fixtures/`）・テストヘルパー（`test/test_helper.rb`）・<br>
> メールプレビュー（`test/mailers/previews/`）も整備済みです。

<br>

---

<br>

## 🐛 トラブルシューティング

<br>

### ポート 3000 が使用中

<br>

```bash
# 使用中のプロセスを確認する
lsof -i :3000

# 確認後、そのプロセスを終了する（PID は上記コマンドで確認）
kill -9 <PID>
```

<br>

### データベース接続エラー

<br>

```bash
# コンテナとボリュームを完全に削除して再起動する
# ⚠️ -v オプションで DB データも削除されるため注意
docker compose down -v
docker compose up
```

<br>

### gem を足したあと、web が `Could not find ○○ in locally installed gems` で止まる

<br>

```bash
# 【症状】
#   docker compose up で web と css が exited with code 1 になり、
#   Bundler::GemNotFound: Could not find simplecov-1.3.2 in locally installed gems のように出る。
#
# 【原因】
#   gem は、イメージを作るとき（Dockerfile.dev の RUN bundle install）に入る。
#   docker compose exec web bundle install で入れた gem は、そのときのコンテナの中にしかない。
#   gem の置き場所（/usr/local/bundle）は volume にしていないため、
#   コンテナを作り直す（docker compose down → up）と消える。
#
# 【直し方】Gemfile.lock が変わったら（gem を足した・上げた・git pull で変わった）、イメージを作り直す
docker compose down
docker compose build web
docker compose up

# 入ったかの確認（例）
docker compose exec web bundle list | grep simplecov
```

<br>

### Tailwind CSS が反映されない

<br>

```bash
# ビルド成果物が存在するか確認する
docker compose exec web ls app/assets/builds/

# 存在しない場合は手動でビルドする
docker compose exec web bin/rails tailwindcss:build
```

<br>

### テスト実行時のエラー

<br>

```bash
# Sprockets キャッシュをクリアする（Permission denied エラーの場合）
sudo rm -rf tmp/cache/assets

# --- テスト用データベースを最新の状態に更新する（正しい手順） ---
#
# 【なぜ①が必要か】
# development DB の「環境ラベル」が test 等にずれていると、
# マイグレーションやテスト準備で ActiveRecord::EnvironmentMismatchError が出る。
# 先に環境ラベルを development に固定しておくと、この警告を防げる。
docker compose exec web bin/rails db:environment:set RAILS_ENV=development

# 【なぜ②が必要か】
# config/database.yml で development / test の接続先 DB を分離済み（#I-3）。
# そのため db:test:prepare を実行しても開発 DB（habitflow_development）は消えず、
# テスト DB（habitflow_test）だけが最新スキーマにリセットされる。
docker compose exec web bin/rails db:test:prepare
```

<br>

### ActiveRecord::EnvironmentMismatchError が出る

<br>

```bash
# 【症状】
# db:migrate や db:test:prepare 実行時に
#   ActiveRecord::EnvironmentMismatchError:
#   You are attempting to modify a database that was last run in `test` environment...
# のような警告が出て処理が止まる。

# 【原因】
# development DB に記録されている「最後に使った環境ラベル」が
# development 以外（test 等）になっているため。

# 【対処】development に戻してから、テスト DB を作り直す。
docker compose exec web bin/rails db:environment:set RAILS_ENV=development
docker compose exec web bin/rails db:test:prepare
```

<br>

### Render デプロイエラー

<br>

| エラー | 原因 | 対処 |
|:---|:---|:---|
| `Missing secret_key_base` | `RAILS_MASTER_KEY` が未設定 | Render の Environment Variables に `config/master.key` の内容を設定 |
| `PG::ConnectionBad` | `DATABASE_URL` が未設定・間違っている | Render の Environment の `DATABASE_URL`（Neon の直接の接続）を確認する。Render の DB は使わないため、`render.yaml` に `fromDatabase` は書かない |
| `PG::InFailedSqlTransaction`（マイグレーション中） | `DATABASE_URL` が Neon のプール接続（ホスト名に `-pooler`） | 直接の接続に変える（technical-notes の 233） |
| デプロイが終わらず、サイトも開かない | GoodJob を fork の前後で止めて起こし直していない など | すぐに Render で1つ前のデプロイに戻す（Auto-Deploy が Off になるので、直したあと On に戻す）。原因は technical-notes の 235 |
| CSS が全く適用されない | `RAILS_SERVE_STATIC_FILES` が未設定 | Environment Variables に `RAILS_SERVE_STATIC_FILES=true` を追加 |
| `acts_as_list` チェックサムエラー（frozen mode） | `Gemfile.lock` の `acts_as_list` エントリが空のまま push された | `docker compose exec web bundle install` を実行して `Gemfile.lock` を更新し再 push |

<br>

---

<br>

## 📚 関連ドキュメント

<br>

| ドキュメント | 内容 |
|:---|:---|
| [`docs/user_guide.md`](docs/user_guide.md) | **使い方ガイド**: 初めて使う方向けの操作手順 |
| [`docs/architecture.md`](docs/architecture.md) | **設計・技術実装ノート**: サービス設計・ER図・技術選定の理由・実装詳細 |
| [`docs/development.md`](docs/development.md) | **開発進捗ログ**: Week別SP管理・Issue完了記録・テスト推移・教訓まとめ |
| [`docs/operations.md`](docs/operations.md) | **運用・デプロイ手順**: 本番の構成・環境変数・デプロイとロールバック・スリープ対策・トラブル対応 |
| [`docs/logging_and_backup.md`](docs/logging_and_backup.md) | **ログ確認・バックアップ手順**: 本番ログの見方・ログに残さない項目・バックアップと復元 |
| [`docs/features.md`](docs/features.md) | **本リリース実装済み機能の詳細**: ISSUE ごとの実装ポイント |
| [`docs/technical-notes.md`](docs/technical-notes.md) | **技術的な工夫の詳細**: 設計判断・実装の工夫 |
| [`docs/lessons-learned.md`](docs/lessons-learned.md) | **開発を通じて得た教訓**: 失敗と学びの記録 |

<br>

---

<br>

## 🏆 開発を通じて得た主要な教訓

<br>

196 項目の開発の教訓（マイグレーション運用・Docker・トランザクション設計・<br>
AI 失敗前提設計・セキュリティなど）をまとめています。

<br>

👉 **[開発を通じて得た主要な教訓（docs/lessons-learned.md）](docs/lessons-learned.md)**

<br>

---

<br>

## 📄 ライセンス

<br>

このプロジェクトは個人の学習・ポートフォリオ目的で作成されています。

<br>

---

<br>

*© 2026 HabitFlow — 甘えを可視化する*
