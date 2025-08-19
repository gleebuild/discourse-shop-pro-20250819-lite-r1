class CreateShopProducts < ActiveRecord::Migration[7.0]
  def up
    return if ActiveRecord::Base.connection.data_source_exists?(:shop_products)
    create_table :shop_products do |t|
      t.string  :title, null: false
      t.text    :description
      t.integer :price_cents, null: false, default: 0
      t.boolean :on_sale, null: false, default: true
      t.integer :stock, null: false, default: 0
      t.string  :first_image
      t.timestamps
    end
    add_index :shop_products, :on_sale
  end
  def down
    drop_table :shop_products if ActiveRecord::Base.connection.data_source_exists?(:shop_products)
  end
end
