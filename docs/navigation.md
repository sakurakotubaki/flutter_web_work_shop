# go vs push (go_router)

- `go` / `TypedRoute().go(context)`
  - 単にアプリの場所（URL）を設定して遷移します。
  - 呼び出し元で `await` して戻り値を受け取ることは想定されていません。
  - ブラウザの履歴やナビゲーションスタックの扱いはルーターに依存します。

- `push` / `TypedRoute().push(context)`
  - ナビゲーションスタックに新しいエントリを積みます。
  - 遷移先で `context.pop(value)` すると、呼び出し元で `await` してその `value` を受け取れます。
  - モーダルや「戻り値が必要な画面」に向きます。

実験のポイント

1. `NextRoute(from: 'go').go(context)` で遷移して `NextPage` で `context.pop(42)` を呼んでも、呼び出し元に `await` して待っているコードが無いので値は受け取られません。`pop` 自体は動作して戻るが、戻り値を受け取る対象がいません。

2. `const NextRoute(from: 'push').push<int>(context)` で遷移すると、呼び出し元は `await` して戻り値を受け取れます。遷移先で `context.pop(42)` を呼べば `42` が返ります。

3. Web では URL 操作と履歴の扱いがさらに関係するため、`go` は「場所を切り替える」用途、`push` は「履歴に積む」用途、と分けて考えると分かりやすいです。

実例は `lib/src/pages/start_page.dart` と `lib/src/pages/next_page.dart` に追加済みです。