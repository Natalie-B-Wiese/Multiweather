require "rails_helper"

RSpec.describe "Location management", type: :system do
  before do
    driven_by(:rack_test)
  end


  # tests involving successful location creation

  # (I wasn't able to test this test since my limit on ipapi was reached)
  it "gets user IP address and creates location from ip address" do
    visit "/forecasts"

    # the IP input field has placeholder text of the user's current IP address,
    # Make the value of IP Address field be equal to the placeholder (aka the user's current ip address)
    your_IP = find_field('ip')[:placeholder]
    fill_in "IP Address", :with => your_IP


    click_button "Add Location"

    # there should be a delete button that is added to the page when a new record was added
    expect(page).to have_text("Delete")
  end



  it "creates location from street address" do
    visit "/forecasts"

    fill_in "Address", :with => "27603 Raleigh, NC, United States"
    click_button "Add Location"

    expect(page).to have_text("US")
  end











  # tests involving error messages on invalid form
  it "shows error if IP and street address are blank" do
    visit "/forecasts"

    click_button "Add Location"

    # Full error text says: "You must enter an ip address or an address"
    expect(page).to have_text("You must enter")
  end



  it "shows error on invalid IP address" do
    visit "/forecasts"

    fill_in "IP Address", :with => "bnana"
    click_button "Add Location"

    expect(page).to have_text("Invalid IP")
  end



  it "shows error on nonexistent street address" do
    visit "/forecasts"

    fill_in "Address", :with => "qwoehoqwuhhfadsoh"
    click_button "Add Location"

    expect(page).to have_text("Could not find location")
  end



end