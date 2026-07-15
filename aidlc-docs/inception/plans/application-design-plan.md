# Application Design Plan

## 設計計画

### Phase 1: コンポーネント設計
- [x] Model層の定義（Memo, User）
- [x] Controller層の定義（Sessions, Memos）
- [x] View層の定義（レイアウト、一覧、登録、編集、完了一覧）
- [x] Auth0連携コンポーネントの定義

### Phase 2: コンポーネントメソッド設計
- [x] Memoモデルのメソッド定義
- [x] MemoControllerのアクション定義
- [x] SessionsControllerのアクション定義
- [x] ヘルパーメソッドの定義

### Phase 3: サービス層設計
- [x] Auth0認証サービスの設計
- [x] メモ状態判定ロジックの設計

### Phase 4: コンポーネント依存関係
- [x] コンポーネント間の依存関係マッピング
- [x] データフロー図の作成

### Phase 5: 成果物の生成
- [x] components.md の生成
- [x] component-methods.md の生成
- [x] services.md の生成
- [x] component-dependency.md の生成
- [x] application-design.md（統合ドキュメント）の生成
- [x] 設計の完全性と整合性の検証

---

## 設計に関する質問

以下の質問に回答してください。

## Question 1
Auth0との連携方式として、どのアプローチを使用しますか？

A) OmniAuth gem + omniauth-auth0 strategy（Rails標準的なOAuth連携。Callbackベースでセッション管理）

B) Auth0 Ruby SDK を直接使用（より細かい制御が可能だが実装量が増える）

C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 2
メモ一覧のカード表示でのカードレイアウトの方向性はどれを希望しますか？

A) グリッド形式（Bootstrap Grid - 横に複数カードが並ぶ、レスポンシブ対応）

B) リスト形式（縦1列に並ぶ、シンプル）

C) Other (please describe after [Answer]: tag below)

[Answer]: A

## Question 3
期限超過メモの「目立つ色付き」表示のスタイルはどれを希望しますか？

A) カード全体の背景色を変える（例: 薄い赤背景）

B) カードの枠線の色を変える（例: 赤い枠線）

C) カード上部にバッジやラベルで「期限超過」を表示

D) Other (please describe after [Answer]: tag below)

[Answer]: B

## Question 4
ログイン前（未認証状態）のページはどうしますか？

A) シンプルなログインボタンのみのランディングページ

B) アプリの説明＋ログインボタン

C) 直接Auth0のログインページにリダイレクト

D) Other (please describe after [Answer]: tag below)

[Answer]: C

## Question 5
メモの編集画面へのアクセス方法はどれを希望しますか？

A) 一覧のカードをクリックすると編集ページに遷移

B) 一覧のカードをクリックすると詳細ページに遷移し、そこから編集ボタンで編集ページへ

C) Other (please describe after [Answer]: tag below)

[Answer]: A
