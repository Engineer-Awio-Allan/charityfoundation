require "application_system_test_case"

class PartnershipInquiriesTest < ApplicationSystemTestCase
  setup do
    @partnership_inquiry = partnership_inquiries(:one)
  end

  test "visiting the index" do
    visit partnership_inquiries_url
    assert_selector "h1", text: "Partnership inquiries"
  end

  test "should create partnership inquiry" do
    visit partnership_inquiries_url
    click_on "New partnership inquiry"

    fill_in "Contact email", with: @partnership_inquiry.contact_email
    fill_in "Contact name", with: @partnership_inquiry.contact_name
    fill_in "Interest", with: @partnership_inquiry.interest
    fill_in "Message", with: @partnership_inquiry.message
    fill_in "Organization name", with: @partnership_inquiry.organization_name
    click_on "Create Partnership inquiry"

    assert_text "Partnership inquiry was successfully created"
    click_on "Back"
  end

  test "should update Partnership inquiry" do
    visit partnership_inquiry_url(@partnership_inquiry)
    click_on "Edit this partnership inquiry", match: :first

    fill_in "Contact email", with: @partnership_inquiry.contact_email
    fill_in "Contact name", with: @partnership_inquiry.contact_name
    fill_in "Interest", with: @partnership_inquiry.interest
    fill_in "Message", with: @partnership_inquiry.message
    fill_in "Organization name", with: @partnership_inquiry.organization_name
    click_on "Update Partnership inquiry"

    assert_text "Partnership inquiry was successfully updated"
    click_on "Back"
  end

  test "should destroy Partnership inquiry" do
    visit partnership_inquiry_url(@partnership_inquiry)
    click_on "Destroy this partnership inquiry", match: :first

    assert_text "Partnership inquiry was successfully destroyed"
  end
end
