# Ruby実行環境

## 環境情報

- Ruby: rbenv経由でインストール済み

## 実行ルール

1. **rbenvなどPATH依存のコマンド**
   - ruby, gem, bundle などはスクリプトファイル経由で実行する
   - スクリプト冒頭で以下を記述:
     ```bash
     export PATH="$HOME/.rbenv/bin:$PATH"
     eval "$(rbenv init -)"
     ```
