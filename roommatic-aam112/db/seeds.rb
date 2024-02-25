# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


new_york_city = City.create!({name: 'New York City', state: 'New York', country: 'usa'})
boston = City.create!({name: 'Boston', state: 'Massachusetts', country:'usa'})

upper_east_side = Neighborhood.create!({name: 'Upper East Side', city: new_york_city})
west_boston = Neighborhood.create!({name: 'West Boston', city: boston})

apartment_a = Apartment.create!({
  street_address: 'Street A',
  bedrooms: 1,
  rent: 100.99,
  notes: 'MyText short',
  neighborhood: upper_east_side,
  city: new_york_city
})

apartment_b = Apartment.create!({
  street_address: 'Street B',
  bedrooms: 2,
  rent: 200.99,
  notes: 'MyText long',
  neighborhood: west_boston,
  city: boston

Resident.create(name: "John Doe", email: "john@example.com")
Resident.create(name: "Jane Smith", email: "jane@example.com")
Resident.create(name: "Michael Johnson", email: "michael@example.com")

Applicant.create(name: "Alice Brown", email: "alice@example.com")
Applicant.create(name: "Bob Wilson", email: "bob@example.com")
Applicant.create(name: "Emily Davis", email: "emily@example.com")

})