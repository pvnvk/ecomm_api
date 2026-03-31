class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.string :sku
      t.integer :stock
      t.timestamps
    end
    add_index :products, :sku, unique: true
  end
end
