require "application_system_test_case"

class BrokersTest < ApplicationSystemTestCase
  setup do
    @broker = brokers(:one)
  end

  test "visiting the index" do
    visit brokers_url
    assert_selector "h1", text: "Brokers"
  end

  test "should create broker" do
    visit brokers_url
    click_on "New broker"

    click_on "Create Broker"

    assert_text "Broker was successfully created"
    click_on "Back"
  end

  test "should update Broker" do
    visit broker_url(@broker)
    click_on "Edit this broker", match: :first

    click_on "Update Broker"

    assert_text "Broker was successfully updated"
    click_on "Back"
  end

  test "should destroy Broker" do
    visit broker_url(@broker)
    click_on "Destroy this broker", match: :first

    assert_text "Broker was successfully destroyed"
  end
end
