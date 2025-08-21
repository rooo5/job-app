require "test_helper"

class JobAppicationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get job_appications_index_url
    assert_response :success
  end
end
