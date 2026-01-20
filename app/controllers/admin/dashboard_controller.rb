class Admin::DashboardController < ApplicationController
  before_action :require_admin

  def index
    @total_products = Product.count
    @total_categories = Category.count
    @recent_products = Product.order(created_at: :desc).limit(5)
  end
end
