class DiscourseShopPro::Shipment < ActiveRecord::Base
  self.table_name = 'shop_shipments'
  serialize :traces, JSON
  belongs_to :order, class_name: 'DiscourseShopPro::Order', foreign_key: 'order_id', optional: true
end
