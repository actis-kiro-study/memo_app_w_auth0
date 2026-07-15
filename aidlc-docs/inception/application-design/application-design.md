# Application Design（統合ドキュメント）

## 概要

Rails 8 + Auth0認証のメモアプリケーション設計。Bootstrap 5によるUIで、左メニュー＋右コンテンツの2カラムレイアウト。

## 技術選定サマリー

| 項目 | 選定 | 理由 |
|------|------|------|
| 認証方式 | OmniAuth + omniauth-auth0 | Rails標準的アプローチ、実装シンプル |
| カードレイアウト | Bootstrap Grid（グリッド形式） | レスポンシブ対応、視認性が高い |
| 期限超過表示 | カード枠線を赤色に変更 | 視覚的に目立ちつつ控えめ |
| ログイン前ページ | Auth0ログインページへ直接リダイレクト | ランディングページ不要、シンプルなフロー |
| 編集へのアクセス | カードクリックで直接編集ページ | 最小遷移数、効率的 |
| 状態管理 | DB: active/completed、動的: overdue判定 | 日付経過で自動的に期限超過判定 |

## アーキテクチャ概要

```
+-----------------------------------------------+
|                   Browser                      |
+-----------------------------------------------+
          |                        |
          v                        v
+-------------------+    +-------------------+
| Rails Application |    |      Auth0        |
| (Puma Server)     |    | (External SaaS)   |
+-------------------+    +-------------------+
|  Controllers      |          |
|  - Application    |<---------+ OmniAuth Callback
|  - Sessions       |
|  - Memos          |
+-------------------+
|  Models           |
|  - User           |
|  - Memo           |
+-------------------+
|  Views            |
|  - Layouts        |
|  - Memos          |
|  - Shared         |
+-------------------+
          |
          v
+-------------------+
|     SQLite        |
+-------------------+
```

## Model設計

### users テーブル
| カラム | 型 | 制約 | 説明 |
|--------|------|------|------|
| id | integer | PK | 主キー |
| provider | string | NOT NULL | 認証プロバイダー（"auth0"） |
| uid | string | NOT NULL, UNIQUE | Auth0ユーザーID |
| given_name | string | | 名（OAuthのgiven_name） |
| family_name | string | | 姓（OAuthのfamily_name） |
| email | string | | メールアドレス |
| created_at | datetime | | 作成日時 |
| updated_at | datetime | | 更新日時 |

### memos テーブル
| カラム | 型 | 制約 | 説明 |
|--------|------|------|------|
| id | integer | PK | 主キー |
| user_id | integer | FK, NOT NULL | 所有ユーザー |
| content | text | NOT NULL | メモ内容 |
| due_date | date | NULL許可 | 期限（日付のみ） |
| status | integer | NOT NULL, DEFAULT: 0 | 状態（enum: 0=active, 1=completed） |
| created_at | datetime | | 作成日時 |
| updated_at | datetime | | 更新日時 |

## Controller設計

### ApplicationController
- `before_action :require_authentication`
- ヘルパー: `current_user`, `logged_in?`

### SessionsController
- `create`: Auth0コールバック処理
- `destroy`: ログアウト（ローカルセッション＋Auth0セッション）
- `failure`: 認証エラーハンドリング

### MemosController
- `index`: 継続中メモ一覧（グリッドカード表示）
- `completed`: 完了メモ一覧
- `new` / `create`: メモ登録
- `edit` / `update`: メモ編集（内容・期限・完了状態）

## View設計

### レイアウト構造
```
+--------------------------------------------------+
|                  Navbar (Bootstrap)               |
+--------+-----------------------------------------+
| Left   |          Right Content Area             |
| Menu   |                                         |
|        |  +------+ +------+ +------+             |
| ・一覧  |  | Card | | Card | | Card |             |
| ・完了  |  +------+ +------+ +------+             |
|        |  +------+ +------+ +------+             |
|--------|  | Card | | Card | | Card |             |
| User   |  +------+ +------+ +------+             |
| Logout |                                         |
+--------+-----------------------------------------+
```

### 期限超過カードの表示
- 通常カード: `border: default`
- 期限超過カード: `border-color: red (border-danger)`

## ルーティング

| HTTPメソッド | パス | アクション | 目的 |
|------------|------|---------|------|
| GET | `/auth/auth0/callback` | sessions#create | Auth0コールバック |
| GET | `/auth/failure` | sessions#failure | 認証失敗 |
| DELETE | `/logout` | sessions#destroy | ログアウト |
| GET | `/memos` | memos#index | メモ一覧 |
| GET | `/memos/completed` | memos#completed | 完了メモ一覧 |
| GET | `/memos/new` | memos#new | メモ登録フォーム |
| POST | `/memos` | memos#create | メモ作成 |
| GET | `/memos/:id/edit` | memos#edit | メモ編集フォーム |
| PATCH | `/memos/:id` | memos#update | メモ更新 |

## 認証フロー

1. 未認証ユーザーがアクセス → Auth0ログインページへリダイレクト
2. Auth0でログイン完了 → `/auth/auth0/callback` にコールバック
3. SessionsController#create でユーザー作成/取得＋セッション保存
4. メモ一覧ページへリダイレクト
5. ログアウト時: ローカルセッション破棄 → Auth0ログアウトURL → ルートへリダイレクト

## Gem依存

| Gem | 用途 |
|-----|------|
| omniauth | OAuthミドルウェア |
| omniauth-auth0 | Auth0 Strategy |
| omniauth-rails_csrf_protection | CSRF対策 |
