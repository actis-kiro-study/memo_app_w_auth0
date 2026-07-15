# 要件確認質問

以下の質問に回答してください。各質問の [Answer]: タグの後にアルファベットの選択肢を記入してください。

## Question 1
メモの「期限」はどの粒度で設定しますか？

A) 日付のみ（例: 2026-07-20）

B) 日時（例: 2026-07-20 15:00）

C) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 2
メモの編集では、どの項目を変更可能にしますか？

A) メモ内容のみ

B) メモ内容と期限の両方

C) メモ内容、期限、完了状態すべて

D) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 3
「完了メモ一覧」ページの機能として必要なものは何ですか？

A) 完了メモの一覧表示のみ（閲覧専用）

B) 完了メモの一覧表示＋未完了に戻す機能

C) 完了メモの一覧表示＋未完了に戻す＋削除機能

D) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 4
メモの削除機能は必要ですか？

A) 不要（完了のみで削除なし）

B) 必要（メモの詳細/編集画面から削除可能）

C) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 5
データベースは何を使用しますか？

A) SQLite（開発・小規模向け）

B) PostgreSQL

C) MySQL

D) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 6
Auth0のテナント（ドメインやClient IDなど）は既に作成済みですか？

A) はい、作成済み（設定値を後で提供する）

B) いいえ、Auth0側のセットアップ手順もauth0_operation.mdに含めてほしい

C) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 7: Security Extensions
このプロジェクトでセキュリティ拡張ルールを適用しますか？

A) はい — すべてのセキュリティルールをブロッキング制約として適用する（本番向けアプリケーション推奨）

B) いいえ — セキュリティルールをスキップする（PoC、プロトタイプ、実験的プロジェクト向け）

X) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 8: Resiliency Extensions
このプロジェクトにレジリエンシーベースラインを適用しますか？

A) はい — レジリエンシーベースラインを設計時のベストプラクティスとして適用する（ビジネスクリティカルなワークロード推奨）

B) いいえ — レジリエンシーベースラインをスキップする（PoC、プロトタイプ向け）

X) Other (please describe after [Answer]: tag below)

[Answer]: 

## Question 9: Property-Based Testing Extension
このプロジェクトでプロパティベーステスト（PBT）ルールを適用しますか？

A) はい — すべてのPBTルールをブロッキング制約として適用する

B) 部分的 — 純粋関数とシリアライゼーションのラウンドトリップにのみPBTルールを適用する

C) いいえ — PBTルールをスキップする（シンプルなCRUDアプリケーション向け）

X) Other (please describe after [Answer]: tag below)

[Answer]: 
