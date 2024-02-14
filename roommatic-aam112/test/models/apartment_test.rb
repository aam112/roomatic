require "test_helper"

class ApartmentTest < ActiveSupport::TestCase
  test "apartment must have a street address" do
    city = City.create!(name: 'New City Name', state: 'State Name')
    neighborhood = Neighborhood.create!(name: 'New Neighborhood Name', city: city)
    apartment = Apartment.new(bedrooms: 3, rent: 1500, notes: 'Test notes', city: city, neighborhood: neighborhood)
    assert apartment.invalid?, "Apartment with no street address should be invalid"
  end

  test "apartment must have at least one bedroom" do
    city = City.create!(name: 'New City', state: 'State Name')
    neighborhood = Neighborhood.create!(name: 'New Neighborhood Name', city: city)
    apartment = Apartment.new(street_address: '123 Test St', bedrooms: 0, rent: 1500, notes: 'Test notes', city: city, neighborhood: neighborhood)
    assert apartment.invalid?, "Apartment with zero bedrooms should be invalid"
    assert apartment.errors[:bedrooms].any?, "There should be an error message for bedrooms"
  end

  test "apartment rent must be greater than 100" do
    city = City.create!(name: 'New Name', state: 'State Name')
    neighborhood = Neighborhood.create!(name: 'New Neighborhood Name', city: city)
    apartment = Apartment.new(street_address: '123 Test St', bedrooms: 1, rent: 90, notes: 'Test notes', city: city, neighborhood: neighborhood)
    assert apartment.invalid?, "Apartment with rent 100 or less should be invalid"
    assert apartment.errors[:rent].any?, "There should be an error message for rent less than or equal to 100"
  end
end
