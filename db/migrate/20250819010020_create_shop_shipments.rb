class CreateShopShipments < ActiveRecord::Migration[7.0]
  def up
    return if ActiveRecord::Base.connection.data_source_exists?(:shop_shipments)
    create_table :shop_shipments do |t|
      t.integer :order_id
      t.string  :carrier
      t.string  :tracking_no
      t.string  :status
      t.jsonb   :traces, default: []
      t.timestamps
    end
    add_index :shop_shipments, :order_id
    add_index :shop_shipments, :tracking_no
  end
  def down
    drop_table :shop_shipments if ActiveRecord::Base.connection.data_source_exists?(:shop_shipments)
  end
end
