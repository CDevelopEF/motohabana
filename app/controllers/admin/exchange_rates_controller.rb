class Admin::ExchangeRatesController < ApplicationController
  def index
    # Tomamos la primera tasa o la inicializamos si no existe
    @exchange_rate = ExchangeRate.first_or_initialize
  end

  def create
    @exchange_rate = ExchangeRate.first_or_initialize

    if @exchange_rate.update(exchange_rate_params)
      redirect_to admin_exchange_rates_path, notice: "Tasa actualizada correctamente."
    else
      flash.now[:alert] = "No se pudo actualizar la tasa"
      render :index
    end
  end

  private

  def exchange_rate_params
    params.require(:exchange_rate).permit(:usd_to_cup)
  end
end
