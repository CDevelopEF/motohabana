class ProductsController < ApplicationController
  before_action :require_admin

  def new
    @product = Product.new
    @categories = Category.all
  end

  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to root_path, notice: "Producto creado correctamente"
    else
      @categories = Category.all
      render :new
    end
  end

  def edit
    @product = Product.find(params[:id])
    @categories = Category.all
  end

  def update
    @product = Product.find(params[:id])
    if @product.update(product_params)
      redirect_to root_path, notice: "Producto actualizado correctamente"
    else
      @categories = Category.all
      render :edit
    end
  end

  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to root_path, notice: "Producto eliminado correctamente"
  end
  
  def price_in_cup
    rate = ExchangeRate.order(date: :desc).first
    return price if currency == "CUP" || rate.nil?
    (price * rate.usd_to_cup).round(2)
  end

  private

  def product_params
  params.require(:product).permit(:name, :description, :price, :contact, :category_id, :image)
  end
end
