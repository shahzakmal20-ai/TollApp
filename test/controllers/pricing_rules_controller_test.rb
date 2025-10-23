require "test_helper"

class PricingRulesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get pricing_rules_index_url
    assert_response :success
  end

  test "should get new" do
    get pricing_rules_new_url
    assert_response :success
  end

  test "should get create" do
    get pricing_rules_create_url
    assert_response :success
  end

  test "should get edit" do
    get pricing_rules_edit_url
    assert_response :success
  end

  test "should get update" do
    get pricing_rules_update_url
    assert_response :success
  end

  test "should get destroy" do
    get pricing_rules_destroy_url
    assert_response :success
  end
end
