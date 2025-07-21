require "test_helper"

class IndexControllerTest < ActionDispatch::IntegrationTest
  test "should get about" do
    get index_about_url
    assert_response :success
  end

  test "should get women" do
    get index_women_url
    assert_response :success
  end

  test "should get children" do
    get index_children_url
    assert_response :success
  end

  test "should get getinvolve" do
    get index_getinvolve_url
    assert_response :success
  end

  test "should get donate" do
    get index_donate_url
    assert_response :success
  end

  test "should get stories" do
    get index_stories_url
    assert_response :success
  end

  test "should get parteners" do
    get index_parteners_url
    assert_response :success
  end

  test "should get blogs" do
    get index_blogs_url
    assert_response :success
  end

  test "should get contact" do
    get index_contact_url
    assert_response :success
  end
end
