# コンポーネントメソッド定義

## Memo Model

### スコープ
| メソッド | 入力 | 出力 | 目的 |
|---------|------|------|------|
| `scope :active` | なし | ActiveRecord::Relation | 完了でないメモを返す |
| `scope :completed` | なし | ActiveRecord::Relation | 完了メモを返す |
| `scope :for_user(user)` | User | ActiveRecord::Relation | 指定ユーザーのメモを返す |

### インスタンスメソッド
| メソッド | 入力 | 出力 | 目的 |
|---------|------|------|------|
| `overdue?` | なし | Boolean | 期限超過かどうかを判定（期限あり＆未完了＆期限日<今日） |
| `truncated_content` | なし | String | 先頭50文字を返す |
| `mark_as_completed!` | なし | Boolean | 状態を完了に更新 |
| `mark_as_active!` | なし | Boolean | 状態を継続に更新 |

### バリデーション
- `content`: 必須（presence: true）
- `due_date`: オプション（nilを許可）
- `status`: 必須、enum（active, completed）

## User Model

### クラスメソッド
| メソッド | 入力 | 出力 | 目的 |
|---------|------|------|------|
| `find_or_create_from_auth0(auth_hash)` | OmniAuth::AuthHash | User | Auth0のコールバック情報からユーザーを検索または作成（given_name, family_nameを保存） |

### インスタンスメソッド
| メソッド | 入力 | 出力 | 目的 |
|---------|------|------|------|
| `display_name` | なし | String | 表示名を返す（family_name + given_name） |

### アソシエーション
- `has_many :memos, dependent: :destroy`

## SessionsController

| アクション | HTTPメソッド | パス | 目的 |
|-----------|------------|------|------|
| `create` | GET/POST | `/auth/auth0/callback` | Auth0コールバック処理。ユーザー作成/取得しセッション生成 |
| `destroy` | DELETE | `/logout` | セッション破棄＋Auth0ログアウトURL にリダイレクト |
| `failure` | GET | `/auth/failure` | 認証失敗時のエラーハンドリング |

## MemosController

| アクション | HTTPメソッド | パス | 目的 |
|-----------|------------|------|------|
| `index` | GET | `/memos` | 継続中メモ一覧（カード形式グリッド表示） |
| `completed` | GET | `/memos/completed` | 完了メモ一覧表示 |
| `new` | GET | `/memos/new` | メモ登録フォーム表示 |
| `create` | POST | `/memos` | メモ新規作成処理 |
| `edit` | GET | `/memos/:id/edit` | メモ編集フォーム表示 |
| `update` | PATCH | `/memos/:id` | メモ更新処理（内容・期限・状態） |

### プライベートメソッド
| メソッド | 目的 |
|---------|------|
| `set_memo` | before_actionでメモを取得（自ユーザーのメモのみ） |
| `memo_params` | Strong Parameters |

## ApplicationController

| メソッド | 目的 |
|---------|------|
| `current_user` | セッションからユーザーを取得（ヘルパーメソッド） |
| `require_authentication` | 未認証時にAuth0ログインページへリダイレクト（before_action） |
| `logged_in?` | ログイン状態の判定 |
