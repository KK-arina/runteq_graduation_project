# Operations（運用・デプロイ記録）

> このファイルは HabitFlow の**本番のインフラ構成・デプロイの手順・確認のチェックリスト・スリープ対策・トラブルシューティング**をまとめたドキュメントです。<br>
> 最終更新: 2026年12月（Neon の直接の接続・GoodJob と Puma の設定・スリープ対策の方針 B を反映）

<br>

---

<br>

## 目次

<br>

1. [インフラ構成](#1-インフラ構成)
2. [起動の流れと Render の設定](#2-起動の流れと-render-の設定)
3. [環境変数一覧](#3-環境変数一覧)
4. [デプロイ手順](#4-デプロイ手順)
5. [本番確認チェックリスト](#5-本番確認チェックリスト)
6. [スリープ対策（2026年12月 方針 B）](#6-スリープ対策2026年12月-方針-b)
7. [既知のインフラ制限](#7-既知のインフラ制限)
8. [トラブルシューティング](#8-トラブルシューティング)

<br>

---

<br>

## 1. インフラ構成

<br>

| 項目 | 内容 |
|:---|:---|
| 本番 URL | https://habitflow-web.onrender.com |
| ホスティング | Render（無料プラン・Oregon） |
| DB | Neon Serverless PostgreSQL 16（無料プラン・AWS US West 2 (Oregon)・Compute 0.25 CU 固定） |
| DB への接続 | **直接の接続**（ホスト名に `-pooler` を付けない）。理由は [8. トラブルシューティング](#migration-pooler) を参照 |
| Web サーバー | Puma 7（cluster mode・Worker 2 / Thread 3） |
| バックグラウンドジョブ | GoodJob 4（`:async` モード。Puma の各 Worker の中で動く・スレッド 2） |
| キャッシュ / Action Cable | Solid Cache / Solid Cable（Redis なし。どちらも同じ Neon の DB） |
| メール | Resend（送信元 `no-reply@mail.habitflow-arina.com`） |
| エラー監視 | Sentry |
| CI | GitHub Actions（`ci.yml`：test / lint / scan_js / scan_ruby の4つ）。4つすべて成功してから main にマージする |
| 依存の更新 | Dependabot（bundler・docker・github-actions を毎週月曜 9:00 に確認） |
| デプロイ方式 | GitHub の `main` へのマージで自動デプロイ（Render の Auto-Deploy: On Commit） |
| コンテナ | Docker（マルチステージビルド・`Dockerfile`） |
| タイムゾーン | Asia/Tokyo（JST） |

<br>

### DB の接続数（1 Worker あたり最大 8・合計最大 16）

<br>

`config/database.yml` の `max_connections`（Rails 8.1 で `pool` から名前が変わった）は、GoodJob の README（Database connections）の async モードの計算式で決めています。

<br>

| 内訳 | 数 | 決めている場所 |
|:---|:---:|:---|
| Puma のスレッド | 3 | `config/puma.rb`（`RAILS_MAX_THREADS`、既定 3） |
| LISTEN 用 | 1 | GoodJob の計算式（今は `enable_listen_notify = false` で使っていないが、余裕として残す） |
| cron と実行の管理用 | 2 | GoodJob の計算式 |
| GoodJob のスレッド | 2 | `config/initializers/good_job.rb`（`config.good_job.threads`、`GOOD_JOB_THREADS`、既定 2） |
| **1 Worker あたり** | **8** | |

<br>

Worker が2つなので、Neon への接続は最大 16 です。0.25 CU の直接の接続で使える数（104 のうち 7 は Neon の管理用で、アプリが使えるのは 97）より十分少なくなっています。

<br>

---

<br>

## 2. 起動の流れと Render の設定

<br>

### 起動の流れ

<br>

Render の「Docker Command」は空欄にしてあり、`Dockerfile` の `ENTRYPOINT` と `CMD` で起動します。

<br>

| 順番 | 処理 | 場所 |
|:---:|:---|:---|
| 1 | `bin/rails db:migrate`（未適用のマイグレーションだけを実行。何度実行しても安全） | `bin/docker-entrypoint` |
| 2 | `SEED_IN_PRODUCTION=true` のときだけ `bin/rails db:seed`（習慣テンプレートの読み込み） | `bin/docker-entrypoint` |
| 3 | `exec "$@"` で `./bin/rails server -b 0.0.0.0` を起動（`exec` で Rails を PID 1 にし、SIGTERM で正しく終了させる） | `Dockerfile` の `CMD` |
| 4 | Puma が親プロセスでアプリを読み込み（preload）、Worker を2つ fork する | `config/puma.rb` |
| 5 | fork の前に親プロセスの GoodJob を止め（`before_fork`）、各 Worker の中で動かし直す（`before_worker_boot`） | `config/puma.rb` |

<br>

5 がないと、GoodJob が親プロセスで動いたまま fork され、デプロイ後にすべてのリクエストが固まることがあります（2026-12-08 に発生。technical-notes の 235）。

<br>

### Render の設定

<br>

| 項目 | 設定 |
|:---|:---|
| Region | Oregon（作成後は変えられない） |
| Runtime | Docker |
| Docker Command | 空欄（`Dockerfile` の `CMD` を使う） |
| Auto-Deploy | On Commit |
| Health Check Path | 既定のまま（Render は起動直後に `HEAD /` で確認している） |

<br>

`render.yaml`（Blueprint）は、上の画面の設定に合わせて書いてあります。Blueprint の Auto Sync は **No** にしてあり、Manual Sync の前には必ず差分を確かめます（technical-notes の 224）。

<br>

---

<br>

## 3. 環境変数一覧

<br>

値はここには書きません。各変数の説明は `.env.example` にまとめています。本番は Render の「Environment」で設定し、値をチャット・Issue・スクリーンショットに出さないようにします。

<br>

| 変数名 | 設定場所 | 内容 |
|:---|:---|:---|
| `RAILS_ENV` | render.yaml | `production` |
| `RAILS_MASTER_KEY` | Render の Environment | `config/master.key` の内容 |
| `DATABASE_URL` | Render の Environment | Neon の**直接の接続**の文字列（ホスト名に `-pooler` を付けない） |
| `RAILS_LOG_TO_STDOUT` | render.yaml | `true`（ログを標準出力へ出し、Render の Logs で見られるようにする） |
| `RAILS_SERVE_STATIC_FILES` | render.yaml | `true`（`production.rb` がこの値で静的ファイルの配信を決めている） |
| `WEB_CONCURRENCY` | render.yaml | `2`（Puma の Worker 数。2 以上で cluster mode になる） |
| `RAILS_MAX_THREADS` | 任意 | Puma のスレッド数（既定 3）。DB の `max_connections` にも使われる |
| `GOOD_JOB_THREADS` | 任意 | GoodJob のスレッド数（既定 2）。DB の `max_connections` にも使われる |
| `GOOD_JOB_LOGIN` / `GOOD_JOB_PASSWORD` | Render の Environment | `/good_job` の Basic 認証 |
| `ADMIN_EMAILS` | Render の Environment | 管理画面（`/admin`）を開ける人のメールアドレス |
| `GOOGLE_CLIENT_ID` / `GOOGLE_CLIENT_SECRET` | Render の Environment | Google ログイン |
| `LINE_CHANNEL_ID` / `LINE_CHANNEL_SECRET` | Render の Environment | LINE ログイン |
| `LINE_CHANNEL_ACCESS_TOKEN` | Render の Environment | LINE 通知（Messaging API） |
| `GEMINI_API_KEY` / `GROQ_API_KEY` | Render の Environment | AI 分析 |
| `GROQ_MODEL` / `AI_PROVIDER` | 任意 | AI のモデル・プロバイダの切り替え |
| `RESEND_API_KEY` | Render の Environment | メール送信 |
| `SENTRY_DSN` | Render の Environment | エラー監視（設定したときだけ Sentry が有効になる） |
| `APP_HOST` | 任意 | メール本文のリンクのホスト名（独自ドメインへ移るとき） |
| `SEED_IN_PRODUCTION` | Render の Environment | ふだんは `false`。習慣テンプレートを変えたときだけ `true` にする |
| `PORT` / `RENDER_GIT_COMMIT` | Render が自動で設定 | Puma の待ち受けポート / Sentry の release に使うコミット |

<br>

---

<br>

## 4. デプロイ手順

<br>

### 通常のデプロイ

<br>

1. 作業用のブランチで直し、手元でテスト・RuboCop・Brakeman・bundle-audit を確かめる
2. push して PR を作る
3. CI の4つ（test / lint / scan_js / scan_ruby）がすべて成功してからマージする（apt の 403 で失敗したときは「Re-run failed jobs」）
4. main へのマージで、Render が自動でデプロイする

<br>

### デプロイ後に Logs で確かめること

<br>

| 確かめること | 期待する表示 |
|:---|:---|
| マイグレーション | `Running database migrations...` のあと、エラーがない（新しいものがあれば `migrated` が並ぶ） |
| GoodJob | `[GoodJob] [1] GoodJob scheduler is shut down.` のあと、Worker の番号で `started scheduler` が2回出る |
| 起動 | `Your service is live 🎉` |
| 固まっていないか | `Started HEAD "/"` のすぐ後に `Completed 200 OK` が続く |
| 警告 | `DEPRECATION WARNING` が出ていない |

<br>

### 手動デプロイ

<br>

Render のサービスの画面 → **Manual Deploy** → 「Deploy latest commit」

<br>

### ロールバック（新しい版で問題が起きたとき）

<br>

1. Render のサービスの画面 → **Events** を開く
2. 問題が起きる前の「Deploy live」の行で **Rollback** を押す
3. サイトが動くことを確かめる
4. 原因を直す PR を作る（main を巻き戻さず、直しを足す）
5. **ロールバックすると Auto-Deploy が Off になる**。直しをマージする前に「Settings」で On に戻し、マージ後に自動でデプロイされることを確かめる（Off のままだと、Manual Deploy で出す必要がある）

<br>

---

<br>

## 5. 本番確認チェックリスト

<br>

### 今の確認項目（デプロイ後・依存の更新後）

<br>

| # | 確認項目 | 期待動作 |
|:---:|:---|:---|
| 1 | トップページ | 表示される（スリープ中は起動に約1分） |
| 2 | ログイン（メール・Google・LINE） | 3つともダッシュボードが開く |
| 3 | ログアウト | トップページへ戻る |
| 4 | 習慣の記録 | チェックで即時保存される（`POST /habits/:id/habit_records` が 200） |
| 5 | 古い画面からの送信 | 422 になり、画面の一番上に「画面が古くなっていたため…」と表示される（500 にならない） |
| 6 | パスワード再設定 | 登録済みのアドレスにメールが届く（GoodJob に `ActionMailer::MailDeliveryJob` が Succeeded で残る） |
| 7 | GoodJob の管理画面 | `/good_job` に入れる。警告が出ていない。Cron が6件 |
| 8 | 夜中のジョブ | 翌朝、4:05 のストリーク計算・4:10 のお休みモード解除が1回ずつ Succeeded |
| 9 | リアルタイム更新 | Logs に `Successfully upgraded to WebSocket` が出る |
| 10 | Sentry | 未解決の Issue が増えていない |

<br>

### MVP 期の確認の記録（Issue #37・2026年3月）

<br>

ランディングページ・登録・ログイン・習慣の作成と削除・日次記録・週次振り返り・PDCA ロック・JST の日付境界・レスポンシブ・404 ページの23項目を確認し、すべて合格しました。詳細は [`archive/mvp-verification.md`](archive/mvp-verification.md) にまとめています。

<br>

---

<br>

## 6. スリープ対策（2026年12月 方針 B）

<br>

### 経緯

<br>

| 時期 | 対策 | 結果 |
|:---|:---|:---|
| MVP 期 | Google Apps Script（10分おき）・UptimeRobot（5分おき）で `/up` に24時間アクセス | DB を Neon に移したあと、Neon の Compute の月の上限（100 CU-時間）を使い切り、DB が止まって全ページが表示できなくなった（2026年10月17日〜11月1日） |
| 2026年10月〜 | 常時起動をやめ、スリープを仕様として許容 | 利用者から「開くのに時間がかかる」という声 |
| 2026年12月8日〜12日 | **方針 B**：平日 9:00〜19:00 だけ起こす | 昼間はほとんど開かず、使う朝と夜に起きていなかった |
| 2026年12月12日〜（今） | 毎日の朝と夜だけ起こす | 下記 |

<br>

### 今の運用（方針 B）

<br>

| 項目 | 内容 |
|:---|:---|
| 起こす時間 | **毎日 6:00〜9:30・19:30〜23:00（JST）** |
| 仕組み | 開発者の Google アカウントの Apps Script。10分おきのトリガー（分ベースのタイマー）で `keepAwake` を動かし、時間内なら `https://habitflow-web.onrender.com/up` にアクセスする。時間外は何もしないで終わる（土日も起こす：`WEEKDAYS_ONLY = false`） |
| 夜の定期ジョブ | cron-job.org から GitHub Actions（`wake_render.yml`）を動かし、夜のジョブの前に Render を起こす（technical-notes の 205）。起きずに抜けたジョブは、次に起きたときに登録し直される（243） |
| Neon の使用量の見込み | 月 約62 CU-時間（朝と夜 約56 ＋ 夜の定期ジョブ 約6）。1日に Neon が動くのは約8時間10分（朝・夜はそれぞれ最後のアクセスから Render が止まるまでの約15分を含む）。上限 100 CU-時間に収まる |
| 設定する人 | **開発者1人だけ**。利用者は何も設定しなくてよい（サーバーが起きていれば、誰が開いても速い） |

<br>

### `/up` を使う理由と注意

<br>

`/up` は Rails 標準のヘルスチェックで、ログインが不要です。ただし rack-attack が Rails.cache（Solid Cache ＝ Neon）を使うため、アクセスのたびに DB に少し触れます。また GoodJob はアプリが起きている間、30秒ごとに DB を確認します。そのため「起こしている時間 ＝ Neon が動いている時間」になります。時間を広げるときは、必ず使用量を計算してからにします。

<br>

### 毎月の確認

<br>

- 月の半ばに、Neon の Usage（Compute の CU-時間）を確認する
- 見込みより多いときは、起こす時間を短くする（例：夜の始まりを 20:00 にする）か、土日をやめる（`WEEKDAYS_ONLY = true`）
- Neon の Compute は **0.25 CU 固定**のままにする（Neon コンソール → Branches → production → Computes → Edit）。自動拡大にすると、枠を早く使い切る

<br>

### Apps Script の確かめ方

<br>

- 「トリガー」（目覚まし時計のアイコン）に `keepAwake`・時間主導型・分ベースのタイマー・10分おき が1つある
- 「実行数」（横線3本と ▶ のアイコン）で、10分ごとの実行が並び、朝と夜の時間帯の実行のログに `status=200` が出ている
- Render の Logs で、6:00〜9:30 と 19:30〜23:00 に `GET "/up"` が10分ごとに届き、9:30 過ぎと 23:00 過ぎにサーバーが止まる

<br>

**Google から「Your script, habitflow, has recently failed to finish successfully」のメールが来たとき**

<br>

- エラーの文が `We're sorry, a server error occurred. Please wait a bit and try again.` なら、Google 側（Apps Script を動かすサーバー）の一時的なエラー。HabitFlow や Render のエラーではない
- 止まった時刻が時間外（6:00〜9:30・19:30〜23:00 の外）なら、`keepAwake` は `/up` にアクセスする前に終わる時刻なので、Render とは関係がない（例：2026-12-11 7:43・2026-12-12 5:13。どちらも約8分かかってから止まった）
- 「実行数」で、そのあとの実行が「完了」になっていれば、何もしなくてよい
- 朝と夜の時間帯に何日も続けて止まるときだけ、「実行数」のエラーの内容と、Render の Logs に `GET "/up"` が届いているかを確かめる

<br>

---

<br>

## 7. 既知のインフラ制限

<br>

| 制限 | 内容 | 対策 |
|:---|:---|:---|
| Render 無料プランのスリープ | 15分アクセスがないと止まり、次の起動に約1分かかる | 毎日の朝と夜だけ起こす（⑥） |
| Render 無料プランの稼働時間 | 月 750 時間まで | 方針 B の時間なら収まる |
| Neon 無料プランの Compute 上限 | 月 100 CU-時間を超えると、次の請求期間まで DB が止まる | 0.25 CU 固定・起こす時間を限定（⑥） |
| Neon のバックアップ | 無料プランで戻せる期間（履歴の保持）は短い（Neon の料金ページを参照） | 大きな変更の前に手動でバックアップを取る（[`logging_and_backup.md`](logging_and_backup.md)） |
| Background Worker なし | Render 無料プランでは別のプロセスでジョブを動かせない | GoodJob を `:async` で Web の中で動かす |
| Shell なし | Render 無料プランでは本番のコンテナに入れない | 本番のデータの確認は Neon の SQL Editor で、数を数えるだけの SQL にする |
| ビルド時間 | gem を更新したときなどは数分かかる | マージの前に CI を確かめる |

<br>

---

<br>

## 8. トラブルシューティング

<br>

<a id="migration-pooler"></a>

### デプロイのマイグレーションで `PG::InFailedSqlTransaction` になる

<br>

```
原因: DATABASE_URL が Neon のプール接続（ホスト名に -pooler が付く）になっている。
     Neon のプール接続は PgBouncer の transaction モードで、マイグレーションや、
     GoodJob が使う LISTEN/NOTIFY・セッション単位のアドバイザリーロックに向かない
     （Neon のドキュメントも、マイグレーションには直接の接続を使うよう案内している）。
対処: Render の Environment で DATABASE_URL のホスト名から -pooler を消し、
     「Save, rebuild, and deploy」でデプロイし直す。
     失敗したマイグレーションはトランザクションごと取り消されているので、そのままやり直せる。
     （2026-12-08 に発生。technical-notes の 233）
```

<br>

### デプロイ後、すべてのリクエストが `Started …` のまま止まる

<br>

```
原因: GoodJob が Puma の親プロセスで動いたまま fork されると、Worker が
     「使用中」の状態を引き継いで固まることがある。
対処: まず Events から前の版へ Rollback する。
     config/puma.rb の before_fork / before_worker_boot / before_worker_shutdown / at_exit に
     GoodJob の処理があるかを確かめる（2026-12-08 に追加済み。technical-notes の 235）。
```

<br>

### `/good_job` の入力欄が出たり消えたりして入れない

<br>

```
原因: サーバーがスリープ中で、Render の「起動中」の画面が読み込み直しを繰り返している。
対処: 先にトップページを開いてサーバーを起こしてから、/good_job を開く。
     起きていても繰り返す場合は、シークレットウィンドウで開く（保存された古い認証情報を使わないため）。
```

<br>

### `Missing secret_key_base`

<br>

```
原因: RAILS_MASTER_KEY が Render の Environment に設定されていない
対処: config/master.key の内容を RAILS_MASTER_KEY に設定する
```

<br>

### `PG::ConnectionBad` / DB に接続できない

<br>

```
原因1: DATABASE_URL が間違っている（コピーの途中で切れている など）
原因2: Neon の Compute の月の上限を使い切り、DB が止まっている
対処: Neon のダッシュボードで Usage と、Compute の状態を確かめる
```

<br>

### `ActiveRecord::ConnectionTimeoutError`（接続の空きを待ちきれない）

<br>

```
原因: config/database.yml の max_connections が、Puma と GoodJob のスレッドの合計より少ない
対処: RAILS_MAX_THREADS や GOOD_JOB_THREADS を変えたときは、max_connections が
     計算式（Puma + 1 + 2 + GoodJob）どおりかを確かめる。テストは
     test/integration/good_job_threads_config_test.rb
```

<br>

### CSS / JS が全く適用されない

<br>

```
原因: RAILS_SERVE_STATIC_FILES が未設定（production.rb がこの値で静的ファイルの配信を決めている）
対処: Render の Environment に RAILS_SERVE_STATIC_FILES=true を設定する
```

<br>

### パスワード再設定のメールが届かない

<br>

```
確かめる順番:
1. サーバーが起きているときに送ったか（スリープ中だと送信が届かないことがある）
2. Logs の POST /password_resets で、ActiveRecord の問い合わせが2回以上あるか
   （1回だけなら、そのアドレスのメール登録のユーザーがいない。画面には同じ「送信しました」が出る）
3. GoodJob の Jobs に ActionMailer::MailDeliveryJob が Succeeded で残っているか
4. Resend のダッシュボードの Emails で、Delivered になっているか
```

<br>

### デプロイが `Running database migrations...` のまま終わらない

<br>

- ふだんは、マージから2分ほどで Live になる。5分たっても終わらないときは止まっていると考える
- 2026-12-29 は、このログのすぐあとに前の版が `puma shutdown`（15分アクセスがないためのスリープ）になり、10分以上そのままだった。スリープと重なったためと考えられるが、はっきりした原因は分かっていない
- 直し方：Events から「Cancel deploy」→「Manual Deploy」→「Deploy latest commit」。このときは、これで Live になった
- 防ぎ方：マージの前に本番の画面を1回開き、前の版のスリープと重なりにくくする
- 止まっている間に前の版がスリープすると、サイトが開けないことがあるので、早めにやり直す

<br>

### 夜の起動（GitHub Actions の wake）が `HTTP 429`・`HTTP 503` で失敗する

<br>

- `attempt` の行に 429 や 503 が並び、`Render did not wake up.` で失敗するのは、Render がアプリを起動していないとき。コードの右に `x-render-routing` の値（断られた理由）が出る
- **429** は、Render の入り口がアクセスの回数を制限しているとき。時間をおくと起きる（2026-12-27 と 2026-12-30 は 4:00 が失敗し、4:10 は成功した）。「Re-run」を何度も続けて押さない
- 4:00 だけが失敗し、4:10 が成功していれば、対応は要らない。両方とも失敗したときも、朝 6:00 からの起動で抜けた分が登録される。`/good_job` の Jobs で確かめる
- **503** のときは、まず https://status.render.com の Past Incidents を見る。2026-12-18 17:31〜21:48 UTC の「Free services not spinning up」のように、無料プランだけが起動しない障害がある（このときは 4:05 の起動が失敗した）
- Render の Logs で、その時刻に `Running database migrations...` が出ていなければ、起動そのものがされていない（Render 側の障害）。出ていてエラーで止まっているなら、アプリ側の原因を調べる
- 抜けた cron のジョブは、次に起きたときに12時間前までさかのぼって自動で登録される（technical-notes の 243）。`/good_job` の Jobs で確かめる
- 12時間を超えて止まっていたときだけ、`/good_job` の Cron から手で1回登録する。押す前に、何度動かしても問題ないジョブかを確かめる

<br>

### 本番の習慣テンプレートを入れ直したい

<br>

```
Render の Shell は無料プランでは使えないため、起動時の db:seed を使う。
1. Render の Environment で SEED_IN_PRODUCTION=true にしてデプロイする
2. Logs で反映を確かめる（db:seed はテンプレートを「あれば更新・なければ作成」するだけで、利用者のデータは消さない）
3. SEED_IN_PRODUCTION=false に戻す（起動のたびに DB への問い合わせが増えるため）
```

<br>

---

<br>

*最終更新: 2026年12月*
