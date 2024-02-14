require "test_helper"

class CityTest < ActiveSupport::TestCase
  test "city must have a name" do
    city = City.new(state: 'NY') # Use .new instead of .create! to avoid exceptions
    assert city.invalid?, "City should be invalid without a name"
    assert city.errors[:name].any?, "There should be an error message for missing name"
  end

  test "city must have a unique name" do
    existing_city = City.create!(name: "Existing City", state: 'NY') # Create a valid city
    duplicate_city = City.new(name: "Existing City", state: 'NY') # Attempt to create a duplicate
    assert duplicate_city.invalid?, "City should be invalid without a unique name"
    assert duplicate_city.errors.of_kind? :name, :taken
  end
end