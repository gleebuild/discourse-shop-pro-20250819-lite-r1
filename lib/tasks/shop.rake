namespace :shop do
  desc "Seed some sample products"
  task seed: :environment do
    puts "[shop:seed] creating sample products..."
    6.times do |i|
      DiscourseShopPro::Product.where(title: "测试商品#{i+1}").first_or_create! do |p|
        p.price_cents = (i+1)*1999
        p.on_sale = true
        p.stock = 99
        p.first_image = "https://via.placeholder.com/300x200?text=Product+#{i+1}"
        p.description = "示例商品描述 #{i+1}"
      end
    end
    puts "[shop:seed] done."
  end
end
