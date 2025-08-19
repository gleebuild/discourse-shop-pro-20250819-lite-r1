# frozen_string_literal: true
module DiscourseShopPro
  class Engine < ::Rails::Engine
    engine_name DiscourseShopPro::PLUGIN_NAME
    isolate_namespace DiscourseShopPro
  end
end

Discourse::Application.routes.append do
  mount ::DiscourseShopPro::Engine, at: '/shop'
end
