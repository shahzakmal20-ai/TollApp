require "test_helper"

class TollPlazasControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get toll_plazas_index_url
    assert_response :success
  end

  test "should get new" do
    get toll_plazas_new_url
    assert_response :success
  end

  test "should get create" do
    get toll_plazas_create_url
    assert_response :success
  end

  test "should get edit" do
    get toll_plazas_edit_url
    assert_response :success
  end

  test "should get update" do
    get toll_plazas_update_url
    assert_response :success
  end

  test "should get destroy" do
    get toll_plazas_destroy_url
    assert_response :success
  end
end
