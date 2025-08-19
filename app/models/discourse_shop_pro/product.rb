class DiscourseShopPro::Product < ActiveRecord::Base
  self.table_name = 'shop_products'
  scope :on_sale, -> { where(on_sale: true) }
end
