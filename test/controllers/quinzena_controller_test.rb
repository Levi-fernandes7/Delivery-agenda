require "test_helper"

class QuinzenaControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get quinzena_index_url
    assert_response :success
  end
end
