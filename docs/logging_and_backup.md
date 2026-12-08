# HabitFlow - ログ確認・バックアップ手順書

**対象環境**: 本番環境（Render ＋ Neon）<br>
**最終更新**: 2026年12月<br>
**関連 Issue**: #35（初版）・technical-notes の 220 / 233

---

## 目次

1. [ログ設定の概要](#1-ログ設定の概要)
2. [Render でのログ確認方法](#2-render-でのログ確認方法)
3. [ログの読み方](#3-ログの読み方)
4. [エラー発生時の調査手順](#4-エラー発生時の調査手順)
5. [データベースのバックアップ（Neon）](#5-データベースのバックアップneon)
6. [よくあるエラーと対処法](#6-よくあるエラーと対処法)

---

## 1. ログ設定の概要

### 設定ファイルの場所

| ファイル | 役割 |
|---|---|
| `config/environments/production.rb` | ログレベル・出力先・タグの設定 |
| `config/initializers/filter_parameter_logging.rb` | 機密情報・利用者の入力内容をログに出さない設定 |
| `render.yaml` | `RAILS_LOG_TO_STDOUT=true` の環境変数設定 |

### 設定内容のまとめ

```ruby
# config/environments/production.rb

# ログレベル: :info（アクセスログ＋エラーを記録）
config.log_level = :info

# 出力先: STDOUT（Render の Logs で確認できる）
# ENV["RAILS_LOG_TO_STDOUT"] が設定されているときだけ有効になる
if ENV["RAILS_LOG_TO_STDOUT"].present?
  logger           = ActiveSupport::Logger.new(STDOUT)
  logger.formatter = config.log_formatter
  config.logger    = ActiveSupport::TaggedLogging.new(logger)
end

# タグ: リクエスト ID を各ログ行の先頭に付ける
config.log_tags = [ :request_id ]
```

### ログに出さない情報（filter_parameter_logging.rb）

次の項目は、ログに **[FILTERED]** と表示され、実際の値は記録されません。

| 種類 | 項目 | 一致のしかた |
|---|---|---|
| 認証・秘密の値 | `passw` `email` `secret` `token` `_key` `crypt` `salt` `certificate` `otp` `ssn` | 部分一致（名前にこの文字を含めば隠す） |
| OAuth のやり取り | `code` `state` | 完全一致 |
| 振り返りの文章 | `reflection_comment` `direct_reason` `background_situation` `next_action` | 完全一致 |
| PMVV | `purpose` `mission` `vision` `value` `current_situation` | 完全一致 |
| 名前・題名・メモ | `name` `title` `memo` `rest_mode_reason` | 完全一致 |

**完全一致にしている理由**（technical-notes の 220）<br>
`:value` と書くと部分一致で `numeric_value`（習慣の数値）まで、`:purpose` と書くと親の `user_purpose` まで隠れてしまうためです。

**部分一致の影響**<br>
`passw` は部分一致のため、パスワード再設定のフォーム（`password_reset`）は、中のメールアドレスごと全体が `[FILTERED]` になります。

```
Parameters: {"authenticity_token" => "[FILTERED]", "password_reset" => "[FILTERED]", "commit" => "リセットメールを送信する"}
```

**コードの中で書き出すログ**<br>
`Parameters:` の行以外でも、利用者の文章や Google・LINE の利用者 ID（`uid`・`line_user_id`）は書き出さず、`user_id` や件数・文字数だけを書き出します。

---

## 2. Render でのログ確認方法

### 確認手順

1. [https://dashboard.render.com](https://dashboard.render.com) にログインする
2. `habitflow-web` を開く
3. 左のメニューの **Logs** を開く
4. 新しいログを流れるように見たいときは **Live tail** にする

### ログの絞り込み（検索）

Logs の上の検索欄で、キーワードで絞り込めます。

| 検索キーワード | 目的 |
|---|---|
| `ERROR` | エラーのログだけを表示 |
| `Completed 500` | 500 エラーだけを表示 |
| `Can't verify CSRF` | 古い画面からの送信（422 になる）を表示 |
| `[GoodJob]` | GoodJob の起動・停止 |
| `DashboardsController` | 特定のコントローラーのログだけを表示 |
| リクエスト ID（例: `3a720b4a`） | 1つのリクエストのログだけを表示 |

**注意**: サーバーがスリープ中に送った操作は、HabitFlow まで届かず、ログに残らないことがあります。調べるときは、先にサーバーを起こしてから操作します。

### 手元のログ

```bash
# web コンテナのログ（Rails・Tailwind の見張り役）
docker compose logs -f web

# 開発環境の Rails のログ（GoodJob の起動なども、ここに出る）
tail -f log/development.log
```

---

## 3. ログの読み方

### 正常なリクエストのログ

```
[3c184fad-…] Started GET "/dashboard" for 172.69.63.70 at 2026-12-08 10:16:22 +0000
[3c184fad-…] Processing by DashboardsController#index as HTML
[3c184fad-…] Completed 200 OK in 1195ms (Views: 298.9ms | ActiveRecord: 21.6ms (17 queries, 2 cached) | GC: 0.6ms)
```

| 部分 | 意味 |
|---|---|
| `[3c184fad-…]` | リクエスト ID（同じリクエストのログを追うため） |
| `Started GET "/dashboard"` | GET で /dashboard を開いた |
| `for 172.69.63.70` | アクセス元の IP（Render の手前の Cloudflare の IP のことが多い） |
| 時刻 | **UTC**。日本時間は +9 時間 |
| `Completed 200 OK` | HTTP ステータス 200（正常） |
| `in 1195ms` | 応答にかかった時間 |
| `ActiveRecord: 21.6ms (17 queries …)` | DB の問い合わせの時間と回数 |

### HTTP ステータス

| ステータス | 意味 | よくある原因 |
|---|---|---|
| `200 OK` | 正常 | - |
| `302 Found` / `303 See Other` | 別の画面へ移動 | ログイン後・保存後・ログアウト後 |
| `404 Not Found` | 見つからない | 無効な ID・`/.well-known/…`（ブラウザや Google が自動で確かめに来るもの。直す必要はない） |
| `422 Unprocessable Content` | 受け付けられない | 入力の誤り・古い画面からの送信（CSRF トークンの不一致） |
| `500 Internal Server Error` | サーバーのエラー | コードの不具合（Sentry にも届く） |

### GoodJob の起動のログ（正常）

```
[GoodJob] [1] GoodJob 4.24.1 started scheduler with queues=* max_threads=2.
[GoodJob] [1] GoodJob shutting down scheduler...
[GoodJob] [1] GoodJob scheduler is shut down.
[GoodJob] [50] GoodJob 4.24.1 started scheduler with queues=* max_threads=2.
[GoodJob] [55] GoodJob 4.24.1 started scheduler with queues=* max_threads=2.
```

`[1]` は Puma の親プロセスです。fork の前に親で止まり、2つの Worker（`[50]`・`[55]`）の中で動き直していれば正常です（technical-notes の 235）。

---

## 4. エラー発生時の調査手順

### STEP 1: Sentry と Logs でエラーを見つける

Sentry の Issues と、Logs の `ERROR` / `Completed 500` の検索で、エラーの時刻とリクエスト ID を確かめます。

### STEP 2: 同じリクエスト ID のログを追う

```
[abc123ef] Started POST "/weekly_reflections" for 1.2.3.4
[abc123ef] Processing by WeeklyReflectionsController#create as HTML
[abc123ef] Parameters: {"weekly_reflection" => {"direct_reason" => "[FILTERED]", …}}
[abc123ef] Completed 422 Unprocessable Content in 15ms
```

### STEP 3: 手元で再現させて直す

```bash
# 手元でテストを書き、修正前のコードで失敗することを確かめてから直す
docker compose exec web bin/rails test test/integration/◯◯_test.rb
```

### 本番のデータを確かめたいとき

Render の無料プランには Shell がないため、Neon の **SQL Editor** を使います。**数を数えるだけ**の SQL にして、個人の情報（メールアドレス・名前・入力した文章）は表示しません。

```sql
-- 例: 登録方法ごとの人数
SELECT COALESCE(provider, '(空)') AS provider, COUNT(*) AS users
FROM users
GROUP BY 1
ORDER BY 2 DESC;
```

---

## 5. データベースのバックアップ（Neon）

### Neon の無料プランのバックアップ

| 項目 | 内容 |
|---|---|
| 自動の履歴（戻せる期間） | 無料プランは短い（期間は Neon の料金ページで確認する） |
| データの保持 | 永続（Render の無料 DB のような90日の削除はない） |
| 容量 | 無料プランの上限まで（Neon の料金ページで確認する） |

戻せる期間が短いため、**大きなマイグレーションや gem の更新の前**には、手動でバックアップを取ります。

### 手動バックアップ（Docker の pg_dump を使う）

手元に PostgreSQL を入れなくても、Docker の `postgres:16` イメージの `pg_dump` を使えます。

**① Neon の接続文字列（直接の接続）を用意する**

Neon のダッシュボード → Connect で、**Connection pooling を Off**（ホスト名に `-pooler` が付かない形）にした接続文字列をコピーします。`pg_dump` は `SET` を使うため、プール接続では動きません。

**② 接続文字列をコマンドの履歴に残さずに読み込み、バックアップを作る**

```bash
mkdir -p ~/habitflow_backups

# read -rs: 入力した文字を画面に表示せず、コマンドの履歴にも残さない
read -rs NEON_DIRECT_URL && export NEON_DIRECT_URL

# -Fc: pg_restore で戻せる形式（圧縮される）
docker run --rm -e NEON_DIRECT_URL postgres:16 \
  sh -c 'pg_dump "$NEON_DIRECT_URL" -Fc' > ~/habitflow_backups/habitflow_$(date +%Y%m%d).dump

unset NEON_DIRECT_URL
ls -la ~/habitflow_backups/
```

**③ 保存の注意**

- バックアップには利用者のデータがすべて入っているため、**リポジトリの中には置かない**（`~/habitflow_backups` などリポジトリの外に置く）
- チャット・クラウドの共有フォルダなどに貼らない
- 不要になった古いファイルは消す

### バックアップから戻す（必要なときだけ）

いきなり本番の DB に戻すと、今のデータを上書きしてしまいます。まず Neon で**新しいブランチ**を作り、そこに戻して中身を確かめてから、本番に切り替えるかを判断します。

```bash
read -rs RESTORE_URL && export RESTORE_URL   # 戻し先（新しいブランチの直接の接続）
docker run --rm -i -e RESTORE_URL postgres:16 \
  sh -c 'pg_restore --no-owner --no-acl -d "$RESTORE_URL"' < ~/habitflow_backups/habitflow_YYYYMMDD.dump
unset RESTORE_URL
```

### 今のデータ量の確かめ方（Neon の SQL Editor）

```sql
SELECT (SELECT COUNT(*) FROM users)              AS users,
       (SELECT COUNT(*) FROM habits)             AS habits,
       (SELECT COUNT(*) FROM habit_records)      AS habit_records,
       (SELECT COUNT(*) FROM weekly_reflections) AS weekly_reflections;
```

---

## 6. よくあるエラーと対処法

### エラー①: `ActiveRecord::RecordNotFound`

**原因**: 存在しないレコードを開いた<br>
**動き**: `ApplicationController` の `rescue_from` で 404 の画面を返す（2026-12-08 に、本番で 500 になっていた登録の順番を修正。technical-notes の 229）

### エラー②: `ActionController::InvalidAuthenticityToken`

**原因**: 古い画面からの送信（ほかのタブでログインし直して、CSRF トークンが新しくなった など）<br>
**動き**: 保存はせず、画面のフォームなら元の画面へ戻して案内を出す。JavaScript からの送信なら 422 と `X-Stale-Page: true` を返し、画面を一番上から表示し直して案内を出す（technical-notes の 229）

### エラー③: `PG::InFailedSqlTransaction`（デプロイのマイグレーション）

**原因**: `DATABASE_URL` が Neon のプール接続（`-pooler`）になっている<br>
**対処**: 直接の接続に変える（[`operations.md`](operations.md) のトラブルシューティング、technical-notes の 233）

### エラー④: `PG::ConnectionBad`

**原因**: `DATABASE_URL` の誤り、または Neon の Compute の月の上限を使い切った<br>
**対処**: Neon のダッシュボードで Usage と Compute の状態を確かめる

### エラー⑤: `ActiveRecord::ConnectionTimeoutError`

**原因**: 接続の数（`max_connections`）が足りない<br>
**対処**: `config/database.yml` の計算式（Puma + 1 + 2 + GoodJob）と、`RAILS_MAX_THREADS`・`GOOD_JOB_THREADS` の値を確かめる（technical-notes の 234）

---

*このドキュメントは Issue #35 で整備し、2026年12月に Neon・GoodJob の構成に合わせて書き直しました。*
