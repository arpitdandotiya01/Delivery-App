require "test_helper"

class Delivery::OrdersControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get delivery_orders_index_url
    assert_response :success
  end

  test "should get update" do
    get delivery_orders_update_url
    assert_response :success
  end
end
