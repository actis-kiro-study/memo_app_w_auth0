# コンポーネント定義

## Model層

### Memo
- **目的**: メモデータの永続化と状態管理
- **責務**:
  - メモデータの保存・取得・更新
  - 期限超過の自動判定
  - ユーザーとの関連付け
  - スコープによるフィルタリング（継続中・完了）

### User
- **目的**: Auth0から取得したユーザー情報の管理
- **責務**:
  - Auth0ユーザー情報の保存（uid, provider, given_name, family_name, email）
  - 表示名の生成（family_name + given_name）
  - メモとの関連付け
  - セッション管理のためのユーザー識別

## Controller層

### SessionsController
- **目的**: Auth0を介した認証フローの管理
- **責務**:
  - Auth0コールバックの処理（ログイン完了時）
  - セッションの作成・破棄
  - 未認証ユーザーのリダイレクト

### MemosController
- **目的**: メモのCRUD操作とページ表示
- **責務**:
  - メモ一覧の表示（継続中メモ）
  - 完了メモ一覧の表示
  - メモの新規作成フォーム表示・登録処理
  - メモの編集フォーム表示・更新処理
  - アクセス制御（自分のメモのみ操作可能）

### ApplicationController
- **目的**: 共通コントローラー処理
- **責務**:
  - 認証チェック（before_action）
  - current_userヘルパーの提供
  - 未認証時のリダイレクト処理

## View層

### Layouts
- **application.html.erb**: 基本レイアウト（Bootstrap 5読み込み）
- **左メニュー + 右コンテンツの2カラムレイアウト**（認証後）

### Shared Partials
- **_sidebar.html.erb**: 左メニュー（メモ一覧リンク、完了メモ一覧リンク、ユーザー名、ログアウト）
- **_memo_card.html.erb**: メモカードパーシャル（先頭50文字表示、期限超過時の赤枠線）

### Memos Views
- **index.html.erb**: メモ一覧（グリッド形式カード表示）
- **completed.html.erb**: 完了メモ一覧
- **new.html.erb**: メモ登録フォーム
- **edit.html.erb**: メモ編集フォーム

## Auth0連携コンポーネント

### OmniAuth設定
- **目的**: OmniAuth + omniauth-auth0のミドルウェア設定
- **責務**:
  - Auth0プロバイダーの設定（domain, client_id, client_secret）
  - コールバックURLの設定
  - 認証フロー制御
