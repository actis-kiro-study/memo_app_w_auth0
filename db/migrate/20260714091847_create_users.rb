class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :provider, null: false
      t.string :uid, null: false
      t.string :given_name
      t.string :family_name
      t.string :email

      t.timestamps
    end
    add_index :users, [:provider, :uid], unique: true
  end
end
