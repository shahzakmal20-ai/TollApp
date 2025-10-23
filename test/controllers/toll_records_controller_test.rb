require "test_helper"

class TollRecordsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get toll_records_index_url
    assert_response :success
  end

  test "should get new" do
    get toll_records_new_url
    assert_response :success
  end

  test "should get create" do
    get toll_records_create_url
    assert_response :success
  end

  test "should get show" do
    get toll_records_show_url
    assert_response :success
  end
end
