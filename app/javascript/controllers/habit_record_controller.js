// app/javascript/controllers/habit_record_controller.js
// =============================================================
// Stimulus コントローラー: 習慣記録の即時保存（B-7 最終修正版）
// =============================================================
//
// 【修正内容】
//
//   ① 「変更項目だけ送る」設計に変更（最重要修正）
//
//      【修正前の問題】
//        toggle() と saveNumeric() がメモの値も一緒に送っていた。
//        これにより「チェックした瞬間に古いメモで上書き」が起きるリスクがあった。
//
//        例:
//          ユーザーがメモを入力中（未保存）
//          → チェックボックスを操作
//          → 入力途中のメモが誤って保存される
//
//      【修正後の設計】
//        toggle()     → completed だけ送る
//        saveNumeric() → numeric_value だけ送る
//        saveMemo()   → memo だけ送る
//
//        各操作は「自分の項目だけ」を更新する責務を持つ。
//        Service 側が NOT_PROVIDED で区別するため、送らなかった項目はDBが変わらない。
//
// =============================================================

import { Controller } from "@hotwired/stimulus"

// -------------------------------------------------------------
// 古い画面（CSRF トークンが古い）からの送信への対応
// -------------------------------------------------------------
// 【起きること】
//   ほかのタブでログインし直すと、この画面が持つ CSRF トークンが古くなる。
//   サーバーは保存せずに 422 と「X-Stale-Page: true」のヘッダーを返し、
//   案内（もう一度操作してください）を次の画面に表示する準備をしている。
//   画面を読み込み直せば、新しいトークンと案内が表示される。
// 【422 だけで判断しない理由】
//   入力の誤り（保存できない値）でも 422 が返るため、ヘッダーで見分ける。
// 【戻り値】読み込み直したときは true
function reloadIfStalePage(response) {
  if (response.status === 422 && response.headers.get("X-Stale-Page") === "true") {
    // 読み込み直し（reload）だと、ブラウザが元のスクロール位置に戻すため、
    // 一番上に出る案内（⚠️）が画面の外になり、気づけない。
    // 同じページへ「新しく移動」すると、スクロール位置は戻されず、一番上から表示される。
    // replace を使うのは、ブラウザの「戻る」の履歴を1つ増やさないため。
    // # 以降（ページ内の位置）は付けない（付けると、読み込まずにその位置へ移動するだけになる）。
    window.location.replace(window.location.pathname + window.location.search)
    return true
  }
  return false
}

// 古い画面のため読み込み直すときに投げるエラーの目印（ほかの失敗と見分ける）
const STALE_PAGE_ERROR = "stale-page"

export default class extends Controller {
  // ===========================================================
  // Targets の定義
  // ===========================================================
  static targets = [
    "checkbox",     // チェックボックス（チェック型習慣）
    "loading",      // ローディングスピナー（共通）
    "numericInput", // 数値入力フィールド（数値型習慣）
    "memoArea",     // メモ入力エリア全体（hidden クラスを切り替える）
    "memoToggle",   // 💬 ボタン（アイコン色を変更する）
    "memoTextarea", // メモのテキストエリア（入力値の取得・書き換え）
    "memoCount"     // 文字数カウンター（xx/200 の表示）
  ]

  // ===========================================================
  // Values の定義
  // ===========================================================
  static values = {
    createUrl: String,
    updateUrl: String,
    recordId:  Number
  }

  // ===========================================================
  // connect() ライフサイクルフック
  // ===========================================================
  connect() {
    if (this.hasMemoTextareaTarget) {
      this._originalMemo = this.memoTextareaTarget.value
    }
  }

  // ===========================================================
  // toggle メソッド（チェック型専用）
  // ===========================================================
  //
  // 【修正内容】
  //   メモを一緒に送るのをやめた。
  //   completed だけを送ることで「チェック操作がメモを変更しない」を保証する。
  //
  // 【なぜ completed だけでよいのか】
  //   Service 側が NOT_PROVIDED を使って「送られなかった項目は更新しない」
  //   という部分更新設計になったため、memo を省略しても既存のメモは消えない。
  async toggle() {
    const checkbox  = this.checkboxTarget
    const completed = checkbox.checked

    this._setLoadingState(true, null)

    try {
      // completed だけを送る（memo は送らない = DB の memo は変わらない）
      const body = `completed=${completed ? "1" : "0"}`
      await this._sendRequest(body)
    } catch (error) {
      checkbox.checked = !completed
      console.error("チェック型保存エラー:", error)
    } finally {
      this._setLoadingState(false, null)
    }
  }

  // ===========================================================
  // saveNumeric メソッド（数値型専用）
  // ===========================================================
  //
  // 【修正内容】
  //   メモを一緒に送るのをやめた。
  //   numeric_value だけを送ることで「数値操作がメモを変更しない」を保証する。
  async saveNumeric(event) {
    const input = event.target
    const value = input.value.trim()

    if (value === "") return

    const numericValue = parseFloat(value)

    if (isNaN(numericValue) || numericValue < 0) {
      console.warn("無効な入力値:", value)
      input.value = ""
      return
    }

    this._setLoadingState(true, input)

    try {
      // numeric_value だけを送る（memo は送らない = DB の memo は変わらない）
      const body = `numeric_value=${encodeURIComponent(numericValue)}`
      await this._sendRequest(body)

      input.classList.add("bg-green-50", "border-green-400")
      setTimeout(() => {
        input.classList.remove("bg-green-50", "border-green-400")
      }, 800)

    } catch (error) {
      console.error("数値型保存エラー:", error)
    } finally {
      this._setLoadingState(false, input)
    }
  }

  // ===========================================================
  // toggleMemo メソッド（B-7 追加）
  // ===========================================================
  toggleMemo() {
    const area = this.memoAreaTarget
    area.classList.toggle("hidden")

    if (!area.classList.contains("hidden")) {
      this.memoTextareaTarget.focus()
    }
  }

// app/javascript/controllers/habit_record_controller.js
// saveMemo メソッドのみ以下に差し替える

  // ===========================================================
  // saveMemo メソッド（B-7 追加）
  // ===========================================================
  //
  // 【設計の核心】
  //   memo だけを送る。completed も numeric_value も送らない。
  //   Service 側が NOT_PROVIDED で区別するため、memo だけが更新される。
  //
  // 【Turbo Stream 差し替え後の問題と解決策】
  //   _sendRequest 内で window.Turbo.renderStreamMessage が実行されると
  //   この data-controller="habit-record" 要素全体が新しい HTML に差し替えられる。
  //   差し替え後は this.memoAreaTarget や this.loadingTarget への参照が無効になる。
  //
  //   解決策:
  //     ① _setLoadingState を呼ばない（loadingTarget への参照を避ける）
  //     ② try/finally ではなく try/catch のみにする
  //     ③ DOM差し替え後に古い要素を操作しない
  async saveMemo() {
    const memoValue = this.memoTextareaTarget.value

    if (memoValue.length > 200) {
      alert("メモは200文字以内で入力してください")
      return
    }

    // 保存前にメモエリアを閉じる
    // 【なぜ保存前に閉じるのか】
    //   Turbo Stream の差し替え前に hidden にしておかないと、
    //   差し替え後のレンダリングでエリアの開閉状態が崩れる場合がある。
    //   メモが存在する場合は show_memo_area = true なので
    //   サーバーから返ってくる HTML では展開状態で描画される。
    this.memoAreaTarget.classList.add("hidden")

    try {
      // memo だけを送る
      // completed も numeric_value も送らないことで
      // 「メモ保存がチェック状態や数値を変更しない」を保証する
      const body = `memo=${encodeURIComponent(memoValue)}`

      // _sendRequest の中で Turbo.renderStreamMessage が実行され
      // この要素（data-controller="habit-record"）全体が差し替えられる。
      // 差し替え後は this への参照が無効になるため、
      // await の後に this.xxx を呼んではいけない。
      await this._sendRequest(body)

      // ここに到達した時点でDOMは差し替え済み。
      // this.memoToggleTarget や this.loadingTarget は存在しない。
      // 何もしない（UIの更新はサーバーから返ったHTMLが担う）。

    } catch (error) {
      // 古い画面のため読み込み直している最中なので、失敗の案内は出さない
      if (error.message === STALE_PAGE_ERROR) return

      // エラー時のみメモエリアを再度開く
      // エラーの場合は Turbo Stream が差し替えを実行しないため
      // this.memoAreaTarget はまだ有効な要素を指している
      if (this.hasMemoAreaTarget) {
        this.memoAreaTarget.classList.remove("hidden")
      }
      console.error("メモ保存エラー:", error)
      alert("メモの保存に失敗しました。もう一度お試しください。")
    }

    // 【finally を削除した理由】
    //   finally ブロックで this._setLoadingState(false, null) を呼ぶと
    //   this.loadingTarget にアクセスするが、
    //   Turbo Stream の差し替え後はこの要素が存在しないためエラーになる。
    //   loading の非表示はサーバーから返ってくる HTML（hidden 属性付き）が担う。
  }

  // ===========================================================
  // cancelMemo メソッド（B-7 追加）
  // ===========================================================
  cancelMemo() {
    if (this.hasMemoTextareaTarget) {
      this.memoTextareaTarget.value = this._originalMemo || ""
      this._updateMemoCount(this._originalMemo || "")
    }
    this.memoAreaTarget.classList.add("hidden")
  }

  // ===========================================================
  // updateMemoCount メソッド（B-7 追加）
  // ===========================================================
  updateMemoCount(event) {
    const text = event.target.value
    this._updateMemoCount(text)
  }

  // ===========================================================
  // Private メソッド
  // ===========================================================

  async _sendRequest(body) {
    const url    = this.recordIdValue === 0 ? this.createUrlValue : this.updateUrlValue
    const method = this.recordIdValue === 0 ? "POST" : "PATCH"

    // ───────────────────────────────────────────────────────────
    // タイムアウト処理（#I-3 修正）
    // ───────────────────────────────────────────────────────────
    // 【変更点1】Promise.race → AbortController に変更した理由:
    //   旧実装（Promise.race + setTimeout）は「時間切れ」を検知できても、
    //   裏で走っている fetch 自体は止められない。そのため、サーバー側では
    //   保存が成功しているのに画面だけ「タイムアウト」になる不整合が起きうる。
    //   AbortController なら fetch を確実に中断でき、状態のズレを防げる。
    //
    // 【変更点2】タイムアウトを 8 秒 → 30 秒に延長した理由:
    //   Render の無料プランは 15 分アクセスが無いとスリープし、復帰
    //   （コールドスタート）に 30〜60 秒かかることがある。8 秒だとスリープ
    //   復帰後の最初の1回がほぼ確実に失敗するため、余裕を持たせる。
    //   ウォーム状態では通常 1 秒未満で完了するので、体感速度は変わらない。
    const controller = new AbortController()
    const timeoutId  = setTimeout(() => controller.abort(), 30000)

    let response
    try {
      response = await fetch(url, {
        method,
        headers: {
          "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
          "Accept":       "text/vnd.turbo-stream.html",
          "Content-Type": "application/x-www-form-urlencoded"
        },
        body,
        signal: controller.signal
      })
    } catch (error) {
      // AbortController による中断（＝タイムアウト）を、分かりやすい文言に変換する。
      if (error.name === "AbortError") {
        throw new Error("サーバーの応答に時間がかかっています。少し待ってからもう一度お試しください。")
      }
      throw error
    } finally {
      // 成否にかかわらずタイマーを必ず解除する（不要な setTimeout を残さない）。
      clearTimeout(timeoutId)
    }

    // 古い画面からの送信だった場合は、画面を読み込み直す（案内はサーバーが次の画面に出す）
    if (reloadIfStalePage(response)) throw new Error(STALE_PAGE_ERROR)
    if (!response.ok) throw new Error(`HTTP ${response.status}`)

    const responseText = await response.text()
    window.Turbo.renderStreamMessage(responseText)
  }

  _setLoadingState(isLoading, targetInput = null) {
    if (this.hasCheckboxTarget) {
      this.checkboxTarget.disabled = isLoading
    }
    if (targetInput) {
      targetInput.disabled = isLoading
    }
    if (isLoading) {
      this.loadingTarget.removeAttribute("hidden")
    } else {
      this.loadingTarget.setAttribute("hidden", "")
    }
  }

// app/javascript/controllers/habit_record_controller.js
// _updateMemoCount メソッドのみ修正する

  // _updateMemoCount
  // 【役割】
  //   文字数カウンター（data-habit-record-target="memoCount"）を更新する。
  //   200文字を超えたら保存ボタンを無効化する。
  _updateMemoCount(text) {
    if (!this.hasMemoCountTarget) return

    const count = text.length
    this.memoCountTarget.textContent = `${count}/200`

    // 180文字以上で警告色（赤）にする
    if (count >= 180) {
      this.memoCountTarget.classList.add("text-red-500")
      this.memoCountTarget.classList.remove("text-gray-400")
    } else {
      this.memoCountTarget.classList.add("text-gray-400")
      this.memoCountTarget.classList.remove("text-red-500")
    }

    // ── 追加: 200文字超で保存ボタンを無効化 ────────────────────────────────
    //
    // 【なぜ保存ボタンを無効化するのか】
    //   日本語入力（IME）では maxlength が変換確定前には効かない。
    //   200文字を超えている状態で保存しようとすると
    //   サーバーのバリデーションエラーになるため、
    //   クライアント側でも事前に保存できないようにする。
    //
    // 【querySelectorAll を使う理由】
    //   data-action="click->habit-record#saveMemo" を持つボタンを探す。
    //   Stimulus の Target ではないため querySelector で直接取得する。
    //   memoArea の中にある保存ボタンだけを対象にするため
    //   this.memoAreaTarget.querySelector で絞り込む。
    if (this.hasMemoAreaTarget) {
      const saveButton = this.memoAreaTarget.querySelector('[data-action*="saveMemo"]')
      if (saveButton) {
        if (count > 200) {
          saveButton.disabled = true
          saveButton.classList.add("opacity-50", "cursor-not-allowed")
          saveButton.classList.remove("hover:bg-blue-600")
        } else {
          saveButton.disabled = false
          saveButton.classList.remove("opacity-50", "cursor-not-allowed")
          saveButton.classList.add("hover:bg-blue-600")
        }
      }
    }
    // ────────────────────────────────────────────────────────────────────────
  }

  _updateMemoToggleStyle(hasMemo) {
    if (!this.hasMemoToggleTarget) return

    if (hasMemo) {
      this.memoToggleTarget.classList.add("text-blue-500")
      this.memoToggleTarget.classList.remove("text-gray-400")
    } else {
      this.memoToggleTarget.classList.add("text-gray-400")
      this.memoToggleTarget.classList.remove("text-blue-500")
    }
  }
}