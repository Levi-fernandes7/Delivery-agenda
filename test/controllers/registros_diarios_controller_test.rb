require "test_helper"

class RegistrosDiariosControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get registros_diarios_index_url
    assert_response :success
  end

  test "should get new" do
    get registros_diarios_new_url
    assert_response :success
  end

  test "should get create" do
    get registros_diarios_create_url
    assert_response :success
  end

  test "should get edit" do
    get registros_diarios_edit_url
    assert_response :success
  end

  test "should get update" do
    get registros_diarios_update_url
    assert_response :success
  end

  test "should get destroy" do
    get registros_diarios_destroy_url
    assert_response :success
  end
end
