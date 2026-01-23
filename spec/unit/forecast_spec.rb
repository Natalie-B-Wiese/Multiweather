#require_relative '../../forecast'

require 'rails_helper'

RSpec.describe Forecast do
  # Raleigh, NC
  let(:fc) { Forecast.new(latitude:35.7796, longitude: 78.6382) }


  describe "#get_data_from_ip" do
    it "converts JSON data from IP address into an associative array" do
      
      # the important ipapi fields are 'city', 'region', 'country_code', 'latitude', and 'longitude'
      json_array=
      {
        "ip": "8.8.8.8",
        "version": "IPv4",
        "city" => "Raleigh",
        "region" => "North Carolina",
        "region_code" => "NC",
        "country_code" => "US",
        "country_code_iso3": "USA",
        "country_name": "United States",
        "country_capital": "Washington",
        "country_tld": ".us",
        "continent_code": "NA",
        "in_eu": false,
        "postal": "27603",
        "latitude" => fc.latitude,
        "longitude" => fc.longitude
      }
      
      expected_result = { :name => "RALEIGH, NORTH CAROLINA, US", :latitude => fc.latitude, :longitude => fc.longitude }
      expect(Forecast.get_data_from_ip(json_array)).to eq(expected_result)

    end
  end


  describe "#get_data_from_address" do
    it "converts JSON data from street address into an associative array" do

      # it uses the information in the first match. Everything outside the 0th match is ignored
      json_array={
      "longt"=>fc.longitude,
      "matches"=>"1",  
      "match"=>
        [
          {
            "longt" => fc.longitude, 
            "location" => "RALEIGH,US",
            "matchtype" => "locality",
            "confidence" => "1",
            "MentionIndices" => "",
            "latt" => fc.latitude
          }
        ],
        "latt" => fc.latitude
      }
    
      expected_result = { :name => "RALEIGH, US", :latitude => fc.latitude, :longitude => fc.longitude }
      expect(Forecast.get_data_from_address(json_array)).to eq(expected_result)

    end
    
  end


end
