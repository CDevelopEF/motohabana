class Admin < ApplicationRecord
  has_secure_password

  # Validaciones básicas
  validates :email, presence: true, uniqueness: true
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
end
