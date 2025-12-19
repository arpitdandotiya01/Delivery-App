require "test_helper"

class DeliveryControllerTest < ActionDispatch::IntegrationTest
  test "should get Orders" do
    get delivery_Orders_url
    assert_response :success
  end

  test "should get index" do
    get delivery_index_url
    assert_response :success
  end

  test "should get update" do
    get delivery_update_url
    assert_response :success
  end
end
