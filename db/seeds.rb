require 'faker'

20.times do
  # Podemos também usar o Restaurant.create! (que é o new + save!)
  restaurant = Restaurant.new(
    name: Faker::Restaurant.name,
    city: Faker::Address.city
  )
  restaurant.save!
end
