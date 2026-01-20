class Admin::ProductsController < ApplicationController
  before_action :require_admin
  before_action :set_product, only: [:edit, :update, :destroy]

  def index
     @products = if params[:q].present?
    Product.joins(:category)
           .where("products.name ILIKE :q OR categories.name ILIKE :q", q: "%#{params[:q]}%")
           .order(:name)
  else
    Product.all.order(:name)
  end
  end

  def new
    @product = Product.new
    @categories = Category.all
  end

  def create
  @product = Product.new(product_params)
  if @product.save
    redirect_to admin_products_path, notice: "Producto creado correctamente"
  else
    @categories = Category.all
    render :new
  end
end


  def edit
    @categories = Category.all
  end

  def update
    if @product.update(product_params)
      redirect_to admin_products_path, notice: "Producto actualizado correctamente"
    else
      @categories = Category.all
      render :edit
    end
  end

  def destroy
    @product.destroy
    redirect_to admin_products_path, notice: "Producto eliminado correctamente"
  end
  def price_in_cup
    rate = ExchangeRate.order(date: :desc).first
    return price if currency == "CUP" || rate.nil?
    (price * rate.usd_to_cup).round(2)
  end
  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
  params.require(:product).permit(:name, :description, :price, :contact, :category_id, :image)
  end
end
