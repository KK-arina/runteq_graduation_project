# MVPレビュー依頼（Issue #40 成果物）

> 📌 **MVP レビュー（Issue #40）に提出した原稿の保存版です。** リポジトリの URL と画像のリンクは、今の場所に直しています（画像は本リリースの画面です）。

> このファイルは GitHub の Issue に貼り付けるための原稿です。<br>
> GitHub の Issue 作成画面を開き、以下の内容をコピペして提出してください。

---

以下が GitHub Issue に貼り付ける本文です。

---

## 各種情報

**サービスの概要とMVPで検証する事柄：**

HabitFlow は「なぜ習慣が続かないのか」の真の原因を究明し、改善サイクルを自動化する自己成長サポートアプリです。

多くの習慣管理アプリは「記録するだけ」で終わります。「仕事が忙しかった」「疲れていた」という表面的な言い訳で習慣が途切れ、同じ失敗を繰り返す。**この「甘え」は明文化・可視化されていないから許されてしまいます。**

MVPで検証する事柄：

- 週次振り返りで「できなかった理由」を明文化する習慣が身につくか
- **PDCA強制ロック**（振り返りを完了しないと新しい習慣を追加できない仕組み）が、振り返りを強制する動機付けになるか
- 習慣の日次記録（チェックボックスの即時保存）が継続的な利用に耐えうるか

**サービス名：** HabitFlow（ハビットフロー）

**サービスURL：** https://habitflow-web.onrender.com

> ⚠️ Render 無料プランのため、初回アクセス時は起動まで 30〜60 秒かかる場合があります。Google Apps Script で 10 分おきに ping を送信しスリープ対策済みです。

**デモアカウント：**
- メールアドレス：`test@example.com`
- パスワード：`password`

**GitHubリポジトリ：** https://github.com/KK-arina/runteq_graduation_project

<br>

---

<br>

## READMEレビュー時にMVPリリース時点で実装予定だった機能

- [x] ユーザー登録（メールアドレス・パスワードで新規登録）
- [x] ログイン / ログアウト（bcrypt による安全な認証）
- [x] セッション管理（`reset_session` によるセッション固定攻撃対策）
- [x] 習慣の登録（習慣名・週次目標回数を設定）
- [x] 習慣の削除（論理削除で過去データを保持）
- [x] 日次記録（チェックボックスをクリックするだけで即時保存・ページリロード不要）
- [x] 週次進捗統計（今週の達成率・達成日数を自動計算して表示）
- [x] ダッシュボード（今週の達成率プログレスバー・今日の習慣チェックリスト）
- [x] PDCA ロック警告バナー（振り返り未完了時に警告バナーを表示）
- [x] 週次振り返り一覧（過去の完了済み振り返りと今週の達成率サマリーを表示）
- [x] 週次振り返り入力（今週の習慣実績を確認しながらコメントを記録）
- [x] 週次振り返り詳細（保存済みの振り返り内容と習慣別達成率を閲覧）
- [x] スナップショット保存（振り返り時点の習慣名・目標値を永続保存）
- [x] PDCA 強制ロック発動（月曜 AM4:00 以降、前週振り返りが未完了の場合に自動ロック）
- [x] PDCA 強制ロック中の制限（習慣の新規追加・削除をブロック、日次記録は継続可能）
- [x] PDCA 強制ロック自動解除（振り返り完了で即時解除・緑色バナーで通知）
- [x] レスポンシブデザイン（スマホ・タブレット・PC すべてに対応）
- [x] ハンバーガーメニュー（モバイルでのナビゲーション）
- [x] トースト通知（操作結果をフェードアウトアニメーション付きで表示）
- [x] カスタムエラーページ（404 / 422 / 500 エラーページをカスタムデザインで表示）
- [x] アクセシビリティ（WCAG 2.1 AA 基準準拠）
- [x] 本番環境デプロイ（Render）

<br>

---

<br>

## READMEレビュー時から変更した機能

| 変更種別 | 機能名 | 内容 |
|:---------|:-------|:-----|
| 範囲外に変更 | タスク管理機能 | MVP スコープを最小化するため本リリース以降に移動 |
| 範囲外に変更 | AI 分析連携（自動パース） | 同上 |
| 範囲外に変更 | パスワードリセット | 同上 |
| 範囲外に変更 | オンボーディング（初回ガイド） | 同上 |
| 範囲外に変更 | グラフ・チャート表示 | 同上 |
| 範囲外に変更 | 数値型習慣 | 同上 |
| 範囲外に変更 | 除外日設定 | 同上 |

<br>

---

<br>

## サービスイメージがわかるようなスクリーンショット等

### ① ダッシュボード
今週の達成率と今日の習慣チェックリストを一覧表示します。

![ダッシュボード](https://github.com/KK-arina/runteq_graduation_project/blob/main/docs/screenshots/dashboard_1.png?raw=true)

<br>

### ② 週次振り返り
今週の習慣達成結果を確認し、振り返りコメントを記録する画面です。

![週次振り返り](https://github.com/KK-arina/runteq_graduation_project/blob/main/docs/screenshots/weekly_reflection_1.png?raw=true)

<br>

### ③ 習慣管理
登録済みの習慣と今週の進捗率をカード形式で表示します。

![習慣管理](https://github.com/KK-arina/runteq_graduation_project/blob/main/docs/screenshots/habits_index_1.png?raw=true)

<br>

---

<br>

## テスト状況

```
232 runs, 674 assertions, 0 failures, 0 errors, 0 skips
```

| テストファイル | 種別 | 内容 |
|:--------------|:-----|:-----|
| `test/models/user_test.rb` | モデル | ユーザー認証・バリデーション |
| `test/models/habit_test.rb` | モデル | 習慣管理・論理削除 |
| `test/models/habit_record_test.rb` | モデル | 日次記録・AM4:00 境界値 |
| `test/models/weekly_reflection_test.rb` | モデル | 週次振り返り・complete! |
| `test/integration/user_auth_flow_test.rb` | E2E | 登録→ログイン→ログアウトのフロー |
| `test/integration/habit_full_flow_test.rb` | E2E | 習慣作成→記録→進捗確認のフロー |
| `test/integration/weekly_reflection_flow_test.rb` | E2E | 振り返り作成→詳細確認のフロー |
| `test/integration/pdca_lock_flow_test.rb` | E2E | ロック発動→解除→習慣作成のフロー |
| `test/integration/error_cases_test.rb` | E2E | 404・認可エラー・他ユーザーアクセス防止 |
| `test/integration/production_final_check_test.rb` | E2E | 本番環境最終動作確認（19ケース） |

<br>

---

<br>

## 既知の問題点・制限事項

詳細は [`docs/known_issues.md`](docs/known_issues.md) をご参照ください。

**主な制限事項（抜粋）：**

- Render 無料プランのため、PostgreSQL インスタンスが作成から 90 日で自動削除されます
- パスワードリセット機能は MVP 後に実装予定です
- 習慣はチェック型のみ対応（数値型・除外日設定は MVP 後）

<br>

---

<br>

## 参考リンク

- [デモシナリオ](docs/demo_scenario.md)：レビュー時の操作手順書
- [既知の問題点 & 改善予定リスト](docs/known_issues.md)：詳細な制限事項と今後のロードマップ
