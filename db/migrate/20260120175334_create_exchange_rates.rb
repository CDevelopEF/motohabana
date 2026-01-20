class CreateExchangeRates < ActiveRecord::Migration[8.0]
  def change
    create_table :exchange_rates do |t|
      t.decimal :usd_to_cup
      t.date :date

      t.timestamps
    end
  end
end
