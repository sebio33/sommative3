class CreateStatLines < ActiveRecord::Migration[8.0]
  def change
    create_table :stat_lines do |t|
      t.integer :points
      t.integer :assists
      t.integer :rebounds
      t.references :player, null: false, foreign_key: true
      t.references :game, null: false, foreign_key: true

      t.timestamps
    end
  end
end
