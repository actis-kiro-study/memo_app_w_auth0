class CreateMemos < ActiveRecord::Migration[8.1]
  def change
    create_table :memos do |t|
      t.references :user, null: false, foreign_key: true
      t.text :content, null: false
      t.date :due_date
      t.integer :status, null: false, default: 0

      t.timestamps
    end
  end
end
