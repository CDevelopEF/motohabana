class HomeController < ApplicationController
  before_action :set_exchange_rate
  def index
    @categories    = Category.includes(:products).all
    @products      = Product.all
    @selected_currency = params[:currency] || "CUP"
    @exchange_rate = ExchangeRate.order(date: :desc).first

  end

 def search
  if params[:category_id].present?
    @products = Product.where(category_id: params[:category_id])
  elsif params[:q].present?
    @products = Product.where("name ILIKE ?", "%#{params[:q]}%")
  else
    @products = Product.all
  end
  @categories = Category.all
  render :index

  end

  private
  def set_exchange_rate
    @exchange_rate = ExchangeRate.order(date: :desc).first
  end
end
