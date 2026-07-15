# メモアプリ（Auth0認証付き）

AI-DLC（AI-Driven Development Life Cycle）手順の学習のために作成したアプリケーションです。

Rails 8 + Auth0認証のシンプルなメモ管理アプリケーションです。

## 技術スタック

- Ruby on Rails 8
- SQLite
- Bootstrap 5（CDN）
- importmap
- Auth0（OmniAuth）

## セットアップ

### 前提条件

- Ruby（rbenv経由）
- Rails 8
- SQLite3
- Auth0アカウント

### 1. 依存関係のインストール

```bash
bundle install
```

### 2. Auth0の設定

`auth0_operation.md` に従ってAuth0テナントをセットアップしてください。

### 3. 環境変数の設定

`.env.example` をコピーして `.env` を作成し、Auth0の設定値を入力:

```bash
cp .env.example .env
```

`.env` を編集:
```
AUTH0_DOMAIN=your-tenant.auth0.com
AUTH0_CLIENT_ID=your_client_id
AUTH0_CLIENT_SECRET=your_client_secret
```

### 4. データベースのセットアップ

```bash
bin/rails db:create db:migrate
```

### 5. サーバーの起動

```bash
bin/rails server
```

ブラウザで http://localhost:3000 にアクセスしてください。

## 機能

- **Auth0認証**: ログイン/ログアウト
- **メモ管理**: 登録・編集・完了
- **メモ状態**: 継続・完了・期限超過（自動判定）
- **カード形式表示**: グリッドレイアウト、期限超過は赤枠線で強調
- **左メニュー**: メモ一覧、完了メモ一覧、ユーザー名、ログアウト
