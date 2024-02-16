require "test_helper"

class ApartmentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @apartment = apartments(:apartment_1)
    @user = users(:one)
    login_as(@user) # Authenticate a user before each test
  end

  test "should get index" do
    get apartments_url
    assert_response :success
  end

  test "should get new" do
    get new_apartment_url
    assert_response :success
  end

  test "should create apartment" do
    assert_difference("Apartment.count") do
      post apartments_url, params: { apartment: { bedrooms: 3, city_id: @apartment.city_id, neighborhood_id: @apartment.neighborhood_id, notes: @apartment.notes, rent: 400, street_address: 'newest street' } }
    end

    assert_redirected_to apartment_url(Apartment.last)
  end

  test "should show apartment" do
    get apartment_url(@apartment)
    assert_response :success
  end

  test "should get edit" do
    get edit_apartment_url(@apartment)
    assert_response :success
  end

  test "should update apartment" do
    patch apartment_url(@apartment), params: { apartment: { bedrooms: 5, city_id: @apartment.city_id, neighborhood_id: @apartment.neighborhood_id, notes: @apartment.notes, rent: 300, street_address: 'test another address' } }
    assert_redirected_to apartment_url(@apartment)
  end

  test "should destroy apartment" do
    assert_difference("Apartment.count", -1) do
      delete apartment_url(@apartment)
    end

    assert_redirected_to apartments_url
  end
end
