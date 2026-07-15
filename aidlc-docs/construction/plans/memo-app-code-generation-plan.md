# Code Generation Plan - memo-app

## Unit Context
- **Unit**: memo-app（単一ユニット - Rails 8メモアプリケーション）
- **技術スタック**: Rails 8 / SQLite / Bootstrap 5 / importmap / OmniAuth + Auth0
- **ワークスペースルート**: /home/ta_kondoh/kiro_dev/memo_app_w_auth0
- **コード配置**: ワークスペースルート直下（Rails標準構成）

## 機能カバレッジ
- FR-1: Auth0認証（OmniAuth連携）
- FR-2: メモ管理（登録・編集・完了）
- FR-3: メモデータ構造（content, due_date, status）
- FR-4: メモ一覧（グリッドカード表示、期限超過赤枠）
- FR-5: メモ登録ページ
- FR-6: メモ編集ページ
- FR-7: 完了メモ一覧
- FR-8: レイアウト（左メニュー＋右コンテンツ）

---

## Code Generation Steps

### Step 1: Railsプロジェクト生成
- [x] `rails new` コマンドでRails 8プロジェクトを生成（SQLite、importmap）
- [x] 不要なファイルの確認

### Step 2: Gem依存関係の追加
- [x] Gemfileに追加: omniauth, omniauth-auth0, omniauth-rails_csrf_protection
- [x] `bundle install` 実行

### Step 3: データベースマイグレーション
- [x] Userテーブル作成（provider, uid, given_name, family_name, email）
- [x] Memoテーブル作成（user_id, content, due_date, status）
- [x] `rails db:migrate` 実行

### Step 4: Modelの実装
- [x] User モデル（アソシエーション、find_or_create_from_auth0、display_name）
- [x] Memo モデル（アソシエーション、バリデーション、enum、スコープ、overdue?、truncated_content）

### Step 5: Auth0/OmniAuth設定
- [x] config/initializers/auth0.rb（OmniAuth設定）
- [x] 環境変数の設定ファイル（.env.example）
- [x] dotenv-rails gem追加（開発環境用）

### Step 6: ルーティング設定
- [x] config/routes.rb（Auth0コールバック、ログアウト、memos CRUD、completedアクション）

### Step 7: ApplicationControllerの実装
- [x] 認証チェック（before_action :require_authentication）
- [x] current_user ヘルパー
- [x] logged_in? ヘルパー
- [x] require_authentication メソッド

### Step 8: SessionsControllerの実装
- [x] create アクション（Auth0コールバック処理）
- [x] destroy アクション（ログアウト）
- [x] failure アクション（認証失敗）

### Step 9: MemosControllerの実装
- [x] index アクション（継続中メモ一覧）
- [x] completed アクション（完了メモ一覧）
- [x] new / create アクション（メモ登録）
- [x] edit / update アクション（メモ編集）
- [x] set_memo / memo_params（プライベートメソッド）

### Step 10: レイアウトとBootstrap 5の設定
- [x] application.html.erb（Bootstrap 5 CDN、2カラムレイアウト）
- [x] importmapでのBootstrap JS読み込み設定
- [x] アプリケーション用CSS（app/assets/stylesheets/application.css）

### Step 11: Viewの実装 - 共有パーシャル
- [x] _sidebar.html.erb（左メニュー：メモ一覧、完了メモ一覧、ユーザー名、ログアウト）
- [x] _memo_card.html.erb（カードパーシャル：先頭50文字、期限超過赤枠）

### Step 12: Viewの実装 - メモページ
- [x] memos/index.html.erb（グリッド形式カード一覧、新規登録リンク）
- [x] memos/completed.html.erb（完了メモ一覧、閲覧専用）
- [x] memos/new.html.erb（登録フォーム：内容テキストエリア＋期限日付選択）
- [x] memos/edit.html.erb（編集フォーム：内容＋期限＋完了状態チェックボックス）
- [x] memos/_form.html.erb（共通フォームパーシャル）

### Step 13: Auth0操作手順書の作成
- [x] auth0_operation.md（Auth0テナント作成、アプリケーション設定、コールバックURL設定、ユーザー登録メタデータ設定 given_name/family_name）

### Step 14: 設定ファイルと環境構築
- [x] .env.example（AUTH0_DOMAIN, AUTH0_CLIENT_ID, AUTH0_CLIENT_SECRET）
- [x] README.md（セットアップ手順、起動方法）

### Step 15: コード生成サマリー作成
- [x] aidlc-docs/construction/memo-app/code/code-summary.md（生成ファイル一覧とサマリー）
