require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
  end

  test "should get new" do
    get login_url
    assert_response :success
  end

  test "should create session with valid credentials" do
    post login_url, params: { email: @user.email, password: "password" }
    assert_redirected_to root_url
    assert_equal "Successfully logged in.", flash[:notice]
  end

  test "should not create session with invalid credentials" do
    post login_url, params: { email: @user.email, password: "invalid_password" }
    assert_response :unprocessable_entity
    assert_match "Email or password is incorrect", flash[:alert]
  end

  test "should destroy session" do
    delete logout_url
    assert_redirected_to root_url
    assert_equal "Logged out", flash[:notice]
  end
end
