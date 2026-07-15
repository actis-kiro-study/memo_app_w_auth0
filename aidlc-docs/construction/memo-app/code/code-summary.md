# Code Generation Summary - memo-app

## 生成ファイル一覧

### Model
| ファイル | 説明 |
|---------|------|
| `app/models/user.rb` | Userモデル（Auth0連携、display_name） |
| `app/models/memo.rb` | Memoモデル（enum, スコープ, overdue?, truncated_content） |

### Controller
| ファイル | 説明 |
|---------|------|
| `app/controllers/application_controller.rb` | 認証チェック、current_user、logged_in? |
| `app/controllers/sessions_controller.rb` | Auth0コールバック、ログアウト、認証失敗 |
| `app/controllers/memos_controller.rb` | メモCRUD（index, completed, new, create, edit, update） |

### View
| ファイル | 説明 |
|---------|------|
| `app/views/layouts/application.html.erb` | メインレイアウト（Bootstrap 5 CDN、2カラム） |
| `app/views/shared/_sidebar.html.erb` | 左メニュー（ナビ＋ユーザー情報） |
| `app/views/memos/_memo_card.html.erb` | メモカードパーシャル（期限超過赤枠） |
| `app/views/memos/_form.html.erb` | メモフォームパーシャル |
| `app/views/memos/index.html.erb` | メモ一覧（グリッド表示） |
| `app/views/memos/completed.html.erb` | 完了メモ一覧 |
| `app/views/memos/new.html.erb` | メモ登録ページ |
| `app/views/memos/edit.html.erb` | メモ編集ページ |

### 設定
| ファイル | 説明 |
|---------|------|
| `config/initializers/auth0.rb` | OmniAuth Auth0設定 |
| `config/routes.rb` | ルーティング |
| `config/locales/ja.yml` | 日本語ロケール |
| `.env.example` | 環境変数テンプレート |
| `.env` | 環境変数（Auth0設定値を記入） |

### データベース
| ファイル | 説明 |
|---------|------|
| `db/migrate/20260714091847_create_users.rb` | Usersテーブル作成 |
| `db/migrate/20260714091848_create_memos.rb` | Memosテーブル作成 |

### CSS
| ファイル | 説明 |
|---------|------|
| `app/assets/stylesheets/application.css` | カスタムスタイル（サイドバー、カード、期限超過） |

### ドキュメント
| ファイル | 説明 |
|---------|------|
| `README.md` | セットアップ手順 |
| `auth0_operation.md` | Auth0テナントセットアップ手順書 |

## 技術的な判断

1. **Bootstrap 5はCDN経由**: `cssbundling-rails`のnpxエラーを回避するため、CDNから直接読み込み
2. **期限超過はDB保存せず動的判定**: `overdue?`メソッドでDate.todayと比較
3. **statusはenum**: 整数型でDBに保存（0=active, 1=completed）
4. **カードクリックで直接編集**: 詳細ページを挟まずシンプルな遷移
5. **Auth0ログアウト**: ローカルセッション破棄後、Auth0のv2/logoutエンドポイントへリダイレクト
