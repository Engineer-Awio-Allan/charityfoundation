require "test_helper"

class PartnershipInquiriesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @partnership_inquiry = partnership_inquiries(:one)
  end

  test "should get index" do
    get partnership_inquiries_url
    assert_response :success
  end

  test "should get new" do
    get new_partnership_inquiry_url
    assert_response :success
  end

  test "should create partnership_inquiry" do
    assert_difference("PartnershipInquiry.count") do
      post partnership_inquiries_url, params: { partnership_inquiry: { contact_email: @partnership_inquiry.contact_email, contact_name: @partnership_inquiry.contact_name, interest: @partnership_inquiry.interest, message: @partnership_inquiry.message, organization_name: @partnership_inquiry.organization_name } }
    end

    assert_redirected_to partnership_inquiry_url(PartnershipInquiry.last)
  end

  test "should show partnership_inquiry" do
    get partnership_inquiry_url(@partnership_inquiry)
    assert_response :success
  end

  test "should get edit" do
    get edit_partnership_inquiry_url(@partnership_inquiry)
    assert_response :success
  end

  test "should update partnership_inquiry" do
    patch partnership_inquiry_url(@partnership_inquiry), params: { partnership_inquiry: { contact_email: @partnership_inquiry.contact_email, contact_name: @partnership_inquiry.contact_name, interest: @partnership_inquiry.interest, message: @partnership_inquiry.message, organization_name: @partnership_inquiry.organization_name } }
    assert_redirected_to partnership_inquiry_url(@partnership_inquiry)
  end

  test "should destroy partnership_inquiry" do
    assert_difference("PartnershipInquiry.count", -1) do
      delete partnership_inquiry_url(@partnership_inquiry)
    end

    assert_redirected_to partnership_inquiries_url
  end
end
