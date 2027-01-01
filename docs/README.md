# HabitFlow ドキュメント一覧

> このディレクトリは HabitFlow の **開発・運用ドキュメント** をまとめた場所です。<br>
> 本番の運用手順・使い方・実装の記録と、MVP レビュー時の資料を整理しています。

<br>

---

<br>

## 📚 ドキュメント一覧

<br>

| ファイル | 内容 |
|:---------|:-----|
| [`demo_scenario.md`](demo_scenario.md) | MVPレビュー用のデモ操作手順（所要時間 5〜10 分） |
| [`known_issues.md`](known_issues.md) | MVP 時点の既知の問題点 & 本リリース以降の改善予定リスト |
| [`mvp_review_issue.md`](mvp_review_issue.md) | GitHub Issue 提出用の MVPレビュー依頼原稿（コピペ用） |
| [`er-diagram-mvp.md`](er-diagram-mvp.md) | MVP 時点の ER 図（Mermaid 形式）。今の構成は `db/schema.rb` を参照 |
| [`database-schema-mvp.md`](database-schema-mvp.md) | MVP 時点のテーブル定義書。今の構成は `db/schema.rb` を参照 |
| [`user_guide.md`](user_guide.md) | 初めて使う方向けの操作手順ガイド（本リリースの画面） |
| [`architecture.md`](architecture.md) | 設計・技術実装ノート（技術選定の理由・実装詳細） |
| [`development.md`](development.md) | 開発進捗ログ（Week 別 SP 管理・Issue 完了記録・教訓） |
| [`operations.md`](operations.md) | 運用・デプロイ手順（本番の構成・環境変数・デプロイとロールバック・スリープ対策・トラブル対応） |
| [`logging_and_backup.md`](logging_and_backup.md) | 本番ログの見方・ログに残さない項目・バックアップと復元の手順 |
| [`features.md`](features.md) | 本リリース実装済み機能の詳細（ISSUE 別） |
| [`technical-notes.md`](technical-notes.md) | 技術的な工夫の詳細 |
| [`lessons-learned.md`](lessons-learned.md) | 開発を通じて得た教訓 |
| [`archive/mvp-verification.md`](archive/mvp-verification.md) | MVP 期の検証記録アーカイブ（旧 Issue #7/#9/#37/#39 を統合） |

<br>

---

<br>

## 🎯 目的別に読む順序

<br>

**運用する・本番を直すとき**<br>
1️⃣ [`operations.md`](operations.md) — 本番の構成・環境変数・デプロイとロールバック・スリープ対策・トラブル対応<br>
2️⃣ [`logging_and_backup.md`](logging_and_backup.md) — 本番ログの見方・バックアップと復元<br>
3️⃣ [`technical-notes.md`](technical-notes.md) — 不具合の原因と直し方の記録（番号で参照）

<br>

**使い方を知る・デモをするとき**<br>
1️⃣ [`user_guide.md`](user_guide.md) — 今の画面の操作手順<br>
2️⃣ [`features.md`](features.md) — 実装した機能の詳細（ISSUE 別・リリース後の改善）

<br>

**MVP レビューの記録を見るとき**<br>
[`demo_scenario.md`](demo_scenario.md)・[`known_issues.md`](known_issues.md)・[`mvp_review_issue.md`](mvp_review_issue.md) — MVP 時点のデモ手順・既知の問題・提出した原稿（当時の記録として残しています）

<br>

---

<br>

## 🗂️ スクリーンショット

<br>

実際の画面イメージは [`screenshots/`](screenshots/) フォルダに格納されています。

<br>

| ファイル | 説明 |
|:---------|:-----|
| `screenshots/dashboard_1〜2.png` | ダッシュボード画面（上部・下部） |
| `screenshots/weekly_reflection_1〜3.png` | 週次振り返り画面 |
| `screenshots/habits_index_1.png` | 習慣一覧画面 |
| `screenshots/tasks_1.png` | タスク管理画面 |
| `screenshots/analytics_1〜2.png` | グラフ・進捗分析画面 |
| `screenshots/pmvv_1〜3.png` | PMVV 目標管理・AI 分析画面 |
| `screenshots/mobile_1.png` | スマホ版（Bottom Navigation） |

<br>

---

<br>

## 📅 更新履歴

<br>

| 日付 | 内容 |
|:-----|:-----|
| 2026-03-10 | Issue #40 対応として MVPレビュー用ドキュメントを追加・初版作成 |
| 2026-09-23 | #I-4: README を3ファイルに分割・スクショ更新・MVP検証レポートを archive に統合 |
| 2026-11-14 | ログイン保持（Remember me）・アクセシビリティ改善・AI分析状態の修正を features / technical-notes / lessons-learned に追記 |
| 2026-11-14 | ホーム画面に追加（PWA）・古い画面からのログアウトの修正・omniauth の脆弱性対応を features / technical-notes（191〜198）/ lessons-learned に追記 |
| 2026-11-15 | Lighthouse の指摘への対応（ライブラリの読み込みを必要なページだけに・コントローラーの二重読み込みの解消・文中リンクの下線）を features / technical-notes（199〜201）に追記 |
| 2026-11-15 | DB（Neon）を Render と同じオレゴンへ移行・Sentry のソースマップの配置を technical-notes（202〜203）/ lessons-learned に追記 |
| 2026-11-28 | 管理画面（ユーザー・利用状況）と、作業中に見つけた不具合の修正（AI の連打防止・ログの個人情報・LINE ログインの統合・予約ドメインの判定・N+1・設定ファイルの説明）を features / technical-notes（213〜224）/ lessons-learned に追記 |
| 2026-11-28 | ヘッダーに管理者だけが見える「管理画面」へのリンクを追加・管理画面で「ダッシュボード」が選ばれた表示になる不具合の修正を features / technical-notes（225）に追記 |
| 2026-12-08 | 週次レポートで止めたメールを「スキップ」として数える修正・gem の脆弱性対応（websocket-driver・addressable・rack・oauth2）を technical-notes（226〜228）/ lessons-learned に追記 |
| 2026-12-08 | 古い画面からの送信の案内（CSRF）・平日の日中だけ起こすスリープ対策・Dependabot の整理・GoodJob 4.24 の更新・Neon の直接の接続・DB の接続数・Puma の cluster mode と GoodJob・Tailwind の watch を technical-notes（229〜236）/ lessons-learned に追記。operations / logging_and_backup / er-diagram-mvp / .env.example を今の構成に合わせて更新 |
| 2026-12-08 | user_guide を本リリースの画面に合わせて作り直し・features に 2026年11月下旬〜12月の改善を追記・ルートの README を今の構成（Oregon・直接の接続・スリープ対策・テスト 1108 件・リリース後の改善の一覧）に更新・technical-notes 204 の LISTEN/NOTIFY の記述を今の接続に合わせて修正 |
| 2026-12-08 | 冒頭と「読む順序」を開発・運用向けに更新・MVP 期の資料（ER 図・テーブル定義・architecture）に今の設定との違いを注記・technical-notes 9 / 202・lessons-learned の Puma の Worker 数の記述を修正 |
| 2026-12-08 | Gemini のモデルを gemini-3.5-flash-lite に変更したことを README・features・technical-notes（237）・lessons-learned・.env.example に反映 |
| 2026-12-10 | technical-notes に 238（SimpleCov・Bullet）を追加。ルートの README に「作った理由」「既存のサービスとの違い」「技術選定の理由」「ER 図と設計の意図」「入れなかった機能」を追加 |
| 2026-12-12 | スリープ対策の時間帯を、平日 9:00〜19:00 から毎日 6:00〜9:30・19:30〜23:00 に変更（technical-notes 239・lessons-learned）。README・operations・user_guide・features を更新 |
| 2026-12-19 | gem の更新（good_job 4.24.2 ほか）・crass の脆弱性対応・GoodJob の dequeue_query_sort を technical-notes（240）・features に追記。README の版・テスト件数・改善の一覧、logging_and_backup のログの例を更新 |
| 2026-12-19 | Sentry 7.3 への更新（data_collection・Logs に送らない）と Sentry.initialized? へのそろえを technical-notes（241）・features に追記。README の版・テスト件数・改善の一覧を更新 |
| 2026-12-19 | メールのジョブの引数（パスワードリセットのトークン）をログに書かない修正を technical-notes（242）に追記。README の「ログに残さない項目」・テスト件数・改善の一覧を更新 |
| 2026-12-27 | 夜の起動が `HTTP 429` で断られた件と、抜けた cron の登録し直しを technical-notes（243）・lessons-learned・features に追記。technical-notes 204 / 205・operations・README を今の設定に更新 |
| 2026-12-27 | gem の脆弱性対応と、rack-mini-profiler が動いていなかった件を technical-notes（244）・features に追記。lessons-learned の「require 名」の間違った説明を書き直し。README のテスト件数・改善の一覧を更新 |
| 2026-12-29 | gem の更新（puma 7.2.5・good_job 4.24.3 ほか）を README・features に反映 |
| 2026-12-29 | nokogiri 1.20.0 への更新（脆弱性対応）を README・features に反映 |
| 2026-12-29 | operations に「デプロイが終わらない」ときの直し方を追加 |
| 2026-12-29 | 画面の自動更新の接続にログインを必要にした件を technical-notes（245）に追記。README のログに残さない項目・テスト件数・改善の一覧を更新 |
| 2026-12-29 | テストのあとに開発環境の web が止まる件を technical-notes（246）に追記。README の改善の一覧を更新 |
| 2026-12-30 | 夜の起動が `HTTP 429` で断られたときの結果（抜けた cron が自動で登録された）を technical-notes（243）・operations に追記 |
| 2027-01-01 | GoodJob の古い記録が残っていた件を technical-notes（247）に追記。README のテスト件数・改善の一覧・テストの一覧を更新 |
| 2027-01-01 | msgpack 1.8.8 への更新を README・features に反映 |
