class CreateStockChanges < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_changes do |t|
      t.references :item, null: false, foreign_key: true
      t.integer :amount, null: false
      t.string :reason, null: false

      t.timestamps
    end
  end
end
