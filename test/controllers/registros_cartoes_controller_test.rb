require "test_helper"

class RegistrosCartoesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get registros_cartoes_index_url
    assert_response :success
  end

  test "should get new" do
    get registros_cartoes_new_url
    assert_response :success
  end

  test "should get create" do
    get registros_cartoes_create_url
    assert_response :success
  end

  test "should get edit" do
    get registros_cartoes_edit_url
    assert_response :success
  end

  test "should get update" do
    get registros_cartoes_update_url
    assert_response :success
  end

  test "should get destroy" do
    get registros_cartoes_destroy_url
    assert_response :success
  end
end
