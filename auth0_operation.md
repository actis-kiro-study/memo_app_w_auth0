# Auth0 操作手順書

このドキュメントでは、メモアプリケーションで使用するAuth0テナントのセットアップ手順を説明します。

## 1. Auth0テナントの作成

1. [Auth0](https://auth0.com/) にアクセスし、アカウントを作成（またはログイン）
2. テナントが自動的に作成される（例: `your-app.auth0.com`）

## 2. アプリケーションの作成

1. Auth0ダッシュボードで **Applications** > **Applications** に移動
2. **+ Create Application** をクリック
3. 以下を設定:
   - **Name**: `Memo App`
   - **Application Type**: `Regular Web Applications` を選択
4. **Create** をクリック

## 3. アプリケーション設定

作成したアプリケーションの **Settings** タブで以下を設定:

### 基本情報（コピーして.envに設定）
- **Domain**: `.env` の `AUTH0_DOMAIN` に設定
- **Client ID**: `.env` の `AUTH0_CLIENT_ID` に設定
- **Client Secret**: `.env` の `AUTH0_CLIENT_SECRET` に設定

### Application URIs

| 項目 | 値 |
|------|-----|
| **Allowed Callback URLs** | `http://192.168.135.113:4006/auth/auth0/callback` |
| **Allowed Logout URLs** | `http://192.168.135.113:4006` |
| **Allowed Web Origins** | `http://192.168.135.113:4006` |

※ 本番環境の場合は、本番URLも追加してください。

### 設定の保存
ページ下部の **Save Changes** をクリック

## 4. Googleソーシャルログインの設定

### 4.1 Google接続の有効化
1. Auth0ダッシュボードで **Authentication** > **Social** に移動
2. **Google / Gmail** が表示されている場合はクリック、なければ **+ Create Connection** から **Google** を選択
3. **Settings** で以下を確認:
   - **Client ID** / **Client Secret**: Auth0のデフォルト開発キーが使用される（テスト用にはそのままでOK）
   - 本番環境では、Google Cloud ConsoleでOAuthクライアントIDを作成し設定すること
4. **Permissions** で以下のスコープを有効化:
   - `email`
   - `profile`（given_name, family_name が取得される）
5. **Applications** タブで **Memo App** にチェックを入れて有効化
6. **Save** をクリック

### 4.2 Database接続を無効化（Googleのみにする場合）
Googleアカウントのみでログインさせる場合:

1. **Authentication** > **Database** > **Username-Password-Authentication** に移動
2. **Applications** タブで **Memo App** のチェックを外す
3. **Save** をクリック

※ Database接続も残しておきたい場合はこの手順をスキップしてください。

### 4.3 Universal Loginの確認
1. **Branding** > **Universal Login** に移動
2. **New Universal Login Experience** が選択されていることを確認
3. Googleのみ有効にした場合、ログインページに「Continue with Google」ボタンのみ表示される

## 5. コールバック情報の確認

Googleログイン経由のAuth0コールバックで以下の情報が取得されます:

```ruby
# request.env["omniauth.auth"] の構造（Google連携時）
{
  "provider" => "auth0",
  "uid" => "google-oauth2|xxxxxxxxxxxxx",
  "info" => {
    "email" => "user@gmail.com",
    "given_name" => "太郎",
    "family_name" => "山田",
    "name" => "山田 太郎",
    "image" => "https://lh3.googleusercontent.com/..."
  }
}
```

※ Googleアカウントのプロフィール情報から `given_name` と `family_name` が自動的に取得されます。

## 6. 動作確認

1. Railsサーバーを起動: `bin/rails server -b 0.0.0.0 -p 4006`
2. ブラウザで `http://192.168.135.113:4006` にアクセス
3. Auth0のログインページにリダイレクトされることを確認
4. 「Continue with Google」をクリックしてGoogleアカウントでログイン
5. メモ一覧ページが表示されることを確認
6. 左メニューにユーザー名（Googleアカウントの姓 名）が表示されることを確認
