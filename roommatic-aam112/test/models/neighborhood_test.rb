require "test_helper"

class NeighborhoodTest < ActiveSupport::TestCase
  test "neighborhood must have a name" do
    new_york_city = City.create!(name: 'New York City', state: 'NY')
    
    neighborhood = Neighborhood.new(city: new_york_city)
    
    assert neighborhood.invalid?, "Neighborhood should be invalid without a name"
    assert neighborhood.errors[:name].any?, "There should be an error message for missing name"
  end
end
