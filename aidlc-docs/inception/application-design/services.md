# サービス層設計

## Auth0認証サービス

### OmniAuth設定（config/initializers/auth0.rb）
- **責務**: Auth0プロバイダーの初期化
- **設定項目**:
  - `AUTH0_DOMAIN`: Auth0テナントドメイン
  - `AUTH0_CLIENT_ID`: クライアントID
  - `AUTH0_CLIENT_SECRET`: クライアントシークレット
- **環境変数**: Rails credentialsまたは環境変数で管理

### 認証フロー
```
1. 未認証ユーザーがアクセス
2. ApplicationController#require_authentication でAuth0ログインURLへリダイレクト
3. Auth0でログイン実施
4. Auth0がコールバックURL（/auth/auth0/callback）にリダイレクト
5. SessionsController#create でユーザー作成/取得＋セッション保存
6. メモ一覧ページへリダイレクト
```

### ログアウトフロー
```
1. ユーザーがログアウトクリック
2. SessionsController#destroy でローカルセッション破棄
3. Auth0のログアウトエンドポイントへリダイレクト
4. Auth0がアプリのルートURLにリダイレクト
5. 未認証のためAuth0ログインページへリダイレクト
```

## メモ状態判定ロジック

### 状態管理方針
- **DB保存する状態**: `active`（継続）、`completed`（完了）
- **動的に判定する状態**: `overdue`（期限超過）
- **判定ロジック**: `due_date.present? && due_date < Date.today && status == 'active'`

### 設計理由
- 期限超過はDBカラムではなく、動的に判定する
- 理由: 日付が経過すると自動的に期限超過になるため、DBの状態更新が不要
- 表示時にモデルの`overdue?`メソッドで判定

## ルーティング設計

```ruby
Rails.application.routes.draw do
  # Auth0
  get '/auth/auth0/callback', to: 'sessions#create'
  get '/auth/failure', to: 'sessions#failure'
  delete '/logout', to: 'sessions#destroy', as: :logout

  # Memos
  resources :memos, only: [:index, :new, :create, :edit, :update] do
    collection do
      get :completed
    end
  end

  # Root
  root 'memos#index'
end
```
