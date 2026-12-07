// app/javascript/controllers/dismissible_controller.js
//
// ==============================================================================
// DismissibleController（G-7 追加 / H-9 拡張）
// ==============================================================================
//
// 【このファイルの役割】
//   バナーや通知パネルを「×ボタン」で非表示にする汎用 Stimulus コントローラー。
//   G-7 のダッシュボード PMVV 完了バナーで使用する。
//
// 【H-9 での拡張内容】
//   ✖ で閉じたときに「閉じた状態」をサーバーへ保存できるようにした。
//   data-dismissible-dismiss-url-value にURLが指定されている場合のみ、
//   hide() の中でそのURLへ fetch（PATCH）を送る。
//   これにより、リロード後もバナーが復元されなくなる（✖まで残す要件を満たす）。
//   URLが未指定の既存の使い方では従来どおり「hiddenにするだけ」で動作する（後方互換）。
//
// ==============================================================================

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

export default class extends Controller {
  // static values: このコントローラーが受け取るオプション値の定義
  //   dismissUrl    : ✖押下時に閉じた状態を保存するURL（空なら保存しない＝後方互換）
  //   dismissMethod : 保存リクエストのHTTPメソッド（既定は patch）
  static values = {
    dismissUrl:    String,
    dismissMethod: { type: String, default: "patch" }
  }

  // connect(): Stimulus がこの要素に接続するたびに呼ばれる。
  // Turbo Stream が replace した後も呼ばれるため、
  // hidden クラスを確実に除去してバナーを表示状態にする。
  connect() {
    this.element.classList.remove("hidden")
  }

  // hide(): ✖ボタンから呼ばれる。まず即座に非表示にし、続けてサーバーへ保存する。
  hide() {
    // ① まず見た目を閉じる（サーバー保存の成否に関わらずUIは即座に閉じる）
    this.element.classList.add("hidden")
    // ② 閉じた状態をサーバーへ永続化する（URLが設定されている場合のみ）
    this.persistDismissal()
  }

  // persistDismissal(): 閉じた状態をサーバーに保存する。
  persistDismissal() {
    // dismissUrl が未設定（従来の使い方）なら何もしない＝後方互換
    if (!this.hasDismissUrlValue || this.dismissUrlValue === "") return

    // Rails の CSRF トークンを meta タグから取得する（POST/PATCH に必須）
    const token = document.querySelector('meta[name="csrf-token"]')?.content

    fetch(this.dismissUrlValue, {
      method:  this.dismissMethodValue.toUpperCase(),
      headers: {
        "X-CSRF-Token": token,
        "Accept":       "application/json"
      },
      // 同一オリジンのセッションクッキーを送るために必要
      credentials: "same-origin"
    }).then((response) => {
      // 古い画面からの送信だった場合は、画面を読み込み直す
      reloadIfStalePage(response)
    }).catch((error) => {
      // 保存に失敗してもUI上は閉じたまま維持する。
      // （次回リロードで復活する可能性はあるが、致命的ではないためログのみ）
      console.warn("[dismissible] 閉じ状態の保存に失敗しました:", error)
    })
  }
}