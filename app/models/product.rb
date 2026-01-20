class Product < ApplicationRecord
  belongs_to :category
  has_one_attached :image   # <- esto es clave

  validates :name, :price, :category, presence: true
end
