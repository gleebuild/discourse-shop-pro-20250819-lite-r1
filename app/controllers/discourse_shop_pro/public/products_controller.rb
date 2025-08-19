class DiscourseShopPro::Public::ProductsController < ::ApplicationController
  skip_before_action :ensure_logged_in, raise: false
  skip_before_action :redirect_to_login_if_required, raise: false
  skip_before_action :check_xhr, raise: false
  skip_before_action :preload_json, raise: false
  skip_before_action :verify_authenticity_token, raise: false

  def index
    limit = (params[:limit] || 100).to_i.clamp(1, 200)
    @products = DiscourseShopPro::Product.on_sale.order(created_at: :desc).limit(limit)
    respond_to do |format|
      format.json { render json: @products.as_json(only: [:id, :title, :price_cents, :first_image, :on_sale, :stock]) }
      format.html { render layout: false }
    end
  end

  def show
    p = DiscourseShopPro::Product.find(params[:id])
    render json: p.as_json
  end
end
