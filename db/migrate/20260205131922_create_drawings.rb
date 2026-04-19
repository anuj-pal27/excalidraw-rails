class CreateDrawings < ActiveRecord::Migration[8.1]
  def change
    create_table :drawings do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.jsonb :data

      t.timestamps
    end
  end
end
