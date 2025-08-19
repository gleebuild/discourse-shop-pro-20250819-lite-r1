# discourse-shop-pro-20250819-lite

修复后的最小可用版 Discourse 商城插件（基于你提供的 fix13 包）。

## 功能
- /shop/public/products 列表（JSON + 简单 HTML）
- /shop/public/products/:id 详情（JSON）
- 管理后台「插件 → 本插件」面板：最近 200 条订单，发货按钮（测试模式会自动写入轨迹）
- 物流回调：/shop/logistics/kd100/notify（快递100）
- 数据表：shop_products / shop_orders / shop_shipments（三个迁移，幂等）
- 顶部导航添加“商城”按钮（header-buttons connector）

## 安装
1. 将本目录放入 Discourse 插件目录：/var/discourse/plugins/discourse-shop-pro-20250819-lite
2. 宿主机执行：
   /var/discourse/launcher rebuild app
3. 后台 → 设置 → 搜索 “shop” 开启插件；（可开启 test_mode 方便测试）
4. 进入后台 → 插件 → 本插件，查看管理面板。

## 测试
容器内：
  cd /var/www/discourse && sudo -E -u discourse bundle exec rake shop:seed
前台访问：
  https://你的域名/shop/public/products

