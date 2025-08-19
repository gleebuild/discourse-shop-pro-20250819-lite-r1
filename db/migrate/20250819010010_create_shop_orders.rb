class CreateShopOrders < ActiveRecord::Migration[7.0]
  def up
    return if ActiveRecord::Base.connection.data_source_exists?(:shop_orders)
    create_table :shop_orders do |t|
      t.integer :user_id
      t.integer :product_id
      t.integer :quantity, null: false, default: 1
      t.integer :amount_cents, null: false, default: 0
      t.string  :status, null: false, default: 'pending'
      t.string  :address
      t.string  :phone
      t.jsonb   :extra, default: {}
      t.timestamps
    end
    add_index :shop_orders, :user_id
    add_index :shop_orders, :status
  end
  def down
    drop_table :shop_orders if ActiveRecord::Base.connection.data_source_exists?(:shop_orders)
  end
end
