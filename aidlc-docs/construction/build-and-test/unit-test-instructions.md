# Unit Test Execution

## テストフレームワーク
このプロジェクトは `--skip-test` で生成したため、テストフレームワークは含まれていません。
必要に応じて以下のいずれかを追加してください。

### Option A: Minitest（Rails標準）
```ruby
# Gemfile に追加
group :test do
  gem "minitest"
  gem "rails-controller-testing"
end
```

### Option B: RSpec
```ruby
# Gemfile に追加
group :development, :test do
  gem "rspec-rails"
end
```

セットアップ:
```bash
bundle install
bin/rails generate rspec:install
```

## 手動テスト手順（Modelの動作確認）

### Rails Console でのモデル検証
```bash
bin/rails console
```

```ruby
# Userモデル
user = User.create!(provider: "auth0", uid: "test|123", given_name: "太郎", family_name: "山田", email: "test@example.com")
puts user.display_name  # => "山田 太郎"

# Memoモデル
memo = user.memos.create!(content: "テストメモの内容です。これは50文字を超えるメモ内容のテストで、切り詰めが正しく動作するか確認します。", due_date: Date.yesterday)
puts memo.truncated_content  # => 先頭50文字...
puts memo.overdue?           # => true（期限超過）
puts memo.active?            # => true

memo.mark_as_completed!
puts memo.completed?         # => true
puts memo.overdue?           # => false（完了済みは期限超過にならない）

# スコープ
puts user.memos.active.count
puts user.memos.completed.count
```

## 期待される結果
- `display_name`: "山田 太郎" が返る
- `truncated_content`: 50文字で切り詰められる
- `overdue?`: 期限超過のとき true、完了済みのとき false
- `mark_as_completed!`: ステータスが completed に変わる
- スコープ: active/completed で正しくフィルタされる
