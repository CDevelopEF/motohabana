# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Categorías
categories = ["Repuestos", "Cascos", "Accesorios", "Gomas", "Aceite"].map do |name|
  Category.create!(name: name)
end

# Productos de prueba
categories.each do |cat|
  3.times do |i|
    Product.create!(
      name: "#{cat.name} producto #{i+1}",
      description: "Descripción breve del producto #{i+1} de la categoría #{cat.name}",
      price: (50 + rand(100)),
      contact: "+53 5#{rand(1000000..9999999)}",
      category: cat
    )
  end
end

Admin.create!(email: "ernestopiz866@gmail.com", password: "Ernesto2001*", password_confirmation: "Ernesto2001*")
