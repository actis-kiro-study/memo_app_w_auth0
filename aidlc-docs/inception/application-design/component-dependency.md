# コンポーネント依存関係

## 依存関係マトリクス

| コンポーネント | 依存先 | 依存種別 |
|--------------|--------|---------|
| MemosController | Memo (Model) | データアクセス |
| MemosController | ApplicationController | 継承（認証チェック） |
| SessionsController | User (Model) | ユーザー作成/取得 |
| SessionsController | OmniAuth/Auth0 | 外部認証サービス |
| ApplicationController | User (Model) | current_user取得 |
| Memo (Model) | User (Model) | belongs_to関連 |
| User (Model) | Memo (Model) | has_many関連 |
| Views (Memos) | Memo (Model) | データ表示 |
| Views (Sidebar) | User (Model) | ユーザー名表示 |
| Views (Layout) | Bootstrap 5 | CSSフレームワーク |

## コンポーネント間通信パターン

```
+-------------------+          +-------------------+
|   Browser/User    |          |      Auth0        |
+-------------------+          +-------------------+
        |                              |
        | HTTP Request                 |
        v                              |
+-------------------+                  |
| ApplicationController|               |
| (認証チェック)       |<--- redirect -->|
+-------------------+                  |
        |                              |
        | authenticated                |
        v                              |
+-------------------+     +-------------------+
| MemosController   |     | SessionsController|
| (CRUD操作)        |     | (Auth0 Callback)  |
+-------------------+     +-------------------+
        |                         |
        v                         v
+-------------------+     +-------------------+
|   Memo Model      |     |   User Model      |
|   (データ操作)     |     |   (ユーザー管理)   |
+-------------------+     +-------------------+
        |                         |
        +--- belongs_to/has_many --+
        |
        v
+-------------------+
|     SQLite        |
|   (データ保存)     |
+-------------------+
```

## データフロー

### メモ一覧表示フロー
```
Request → ApplicationController(認証確認)
       → MemosController#index
       → Memo.active.for_user(current_user)
       → View(index.html.erb + _memo_card.html.erb)
       → Response(HTML)
```

### メモ登録フロー
```
Request(POST) → ApplicationController(認証確認)
             → MemosController#create
             → current_user.memos.build(memo_params)
             → memo.save
             → Redirect(memos#index)
```

### 認証フロー
```
Request → ApplicationController(未認証検知)
       → Redirect(Auth0 Login)
       → Auth0(認証処理)
       → Callback(/auth/auth0/callback)
       → SessionsController#create
       → User.find_or_create_from_auth0
       → Session保存
       → Redirect(memos#index)
```

## 外部依存

| 依存先 | 種別 | 用途 |
|--------|------|------|
| Auth0 | 外部SaaS | 認証・ユーザー管理 |
| omniauth-auth0 gem | ライブラリ | Auth0 OmniAuth Strategy |
| omniauth-rails_csrf_protection gem | ライブラリ | CSRF対策 |
| Bootstrap 5 | CDN/importmap | UIフレームワーク |
| SQLite | ローカルDB | データ永続化 |
