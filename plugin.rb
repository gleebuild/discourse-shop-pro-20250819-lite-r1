# frozen_string_literal: true
# name: discourse-shop-pro-20250819-lite
# about: Minimal Shop (Products/Orders/Shipments + KD100 notify) - fixed from fix13
# version: 1.0.0
# authors: GleeBuild + ChatGPT
# required_version: 3.0.0

enabled_site_setting :shop_enabled
register_asset 'stylesheets/common/discourse-shop-pro.scss'

after_initialize do
  module ::DiscourseShopPro
    PLUGIN_NAME = "discourse-shop-pro-20250819-lite"
  end

  require_relative 'lib/discourse_shop_pro/engine'

  # Fallback routes (for safety if engine mount fails)
  Discourse::Application.routes.append do
    get  '/shop/public/products'          => 'discourse_shop_pro/public/products#index'
    get  '/shop/public/products/:id'      => 'discourse_shop_pro/public/products#show'
    get  '/shop/admin/orders'             => 'discourse_shop_pro/admin/orders#index'
    post '/shop/admin/orders/:id/ship'    => 'discourse_shop_pro/admin/orders#ship'
    post '/shop/logistics/kd100/notify'   => 'discourse_shop_pro/logistics#kd100_notify'
  end
end
