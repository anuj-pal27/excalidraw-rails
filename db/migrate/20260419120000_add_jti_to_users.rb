# frozen_string_literal: true

class AddJtiToUsers < ActiveRecord::Migration[8.1]
  def up
    add_column :users, :jti, :string
    execute <<~SQL.squish
      UPDATE users
      SET jti = gen_random_uuid()::text
      WHERE jti IS NULL
    SQL
    change_column_null :users, :jti, false
    add_index :users, :jti, unique: true
  end

  def down
    remove_index :users, :jti
    remove_column :users, :jti
  end
end
