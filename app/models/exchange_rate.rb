class ExchangeRate < ApplicationRecord
  validates :usd_to_cup, presence: true, numericality: { greater_than: 0 }
#   validates :date, presence: true, uniqueness: true
end
