# Build Instructions

## Prerequisites
- **Ruby**: rbenv経由でインストール済み
- **Rails**: 8.1.x
- **SQLite3**: インストール済み
- **Bundler**: gem install bundler
- **環境変数**: `.env` にAuth0設定値が記入済み
- **Auth0**: テナント設定済み（auth0_operation.md参照）

## Build Steps

### 1. 依存関係のインストール
```bash
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"

cd /home/ta_kondoh/kiro_dev/memo_app_w_auth0
bundle install
```

### 2. データベースのセットアップ
```bash
bin/rails db:create db:migrate
```

### 3. 環境変数の確認
`.env` ファイルに以下が設定されていることを確認:
```
AUTH0_DOMAIN=dev-tn0481g5fj2blgd3.us.auth0.com
AUTH0_CLIENT_ID=（設定済み）
AUTH0_CLIENT_SECRET=（設定済み）
```

### 4. ビルド検証（Railsロード確認）
```bash
bin/rails runner "puts 'Rails loaded successfully'"
bin/rails routes
```

### 5. サーバー起動
```bash
bin/rails server -b 0.0.0.0 -p 4006
```

## Expected Output
- `bundle install`: "Bundle complete!" メッセージ
- `db:migrate`: マイグレーション成功メッセージ
- `rails runner`: "Rails loaded successfully"
- サーバー起動: "Listening on http://0.0.0.0:4006"

## Troubleshooting

### Bundle install 失敗
- **原因**: rbenvのPATH未設定
- **解決**: スクリプト冒頭で `export PATH="$HOME/.rbenv/bin:$PATH"` と `eval "$(rbenv init -)"` を実行

### DB migrate 失敗
- **原因**: SQLite3未インストール
- **解決**: `sudo apt-get install libsqlite3-dev`

### Auth0接続エラー
- **原因**: .envのAuth0設定値が未設定
- **解決**: auth0_operation.mdに従い設定値を入力
