require 'net/http'
require 'json'
require 'uri'

class Forecast < ApplicationRecord

    # Define a virtual attribute using attr_accessor
    # store temperature information so it is SPEEEDYYYY
    attr_accessor :my_hash

    # this is called when the page reloads. Everytime the page reloads, my_hash gets reset
    after_initialize do
        if latitude && longitude
            if new_record? || @my_hash.nil?
                puts "Getting forecast information..."
                url="https://api.open-meteo.com/v1/forecast?latitude=#{latitude}&longitude=#{longitude}&hourly=temperature_2m&timezone=auto&temperature_unit=fahrenheit"
                puts url
                weather = Net::HTTP.get(URI(url))
                @my_hash=JSON.parse(weather)
            end
        end
        
    end

    # returns an ip address of your computer
    # this isn't really a forecast method. Perhaps try to put it in another file?
    def self.get_ip_address()
        return Net::HTTP.get(URI('https://ipapi.co/ip/'))
    end

    # returns an array of JSON data from the ip address. This JSON may contain an error message
    def self.get_json_from_ip_address(ip_address)
        loc=URI("https://ipapi.co/#{ip_address}/json/")
        jsonData = Net::HTTP.get(loc)
        locArray=JSON.parse(jsonData)
        return locArray
    end




    # returns an associative array with :name :latitude :longitude
    #jsonArray must be valid json from the ip address ipapi json
    def self.get_data_from_ip(jsonArray)
        
        location_data={}

        # eg RALEIGH, NC, US
        location_data[:name]=(jsonArray["city"] +", "+jsonArray["region"]+", "+jsonArray["country_code"]).upcase;
        location_data[:latitude]=jsonArray['latitude']
        location_data[:longitude]=jsonArray['longitude']

        return location_data;

    end


    



    # returns an associative array with :name :latitude :longitude
    #jsonArray must be valid json from the xyz geocode json
    def self.get_data_from_address (jsonArray)
        #get the first match if there are multiple matches.
        match=jsonArray['match'][0];

        location_data={}

        # Add a space after the commas in the location name since there isn't one
        location_data[:name]=match["location"].gsub(/,/, ', ');
        location_data[:latitude]=match["latt"];
        location_data[:longitude]=match["longt"];

        return location_data;
    end


    # returns an array of JSON data from the street address. This JSON may not have any matches and could throw an error
    def self.get_json_from_address(address)
        jsonData = Net::HTTP.get(URI("https://geocode.xyz/?scantext=#{address}&json=1&auth=71701780296220173843x103903/"))
        locArray=JSON.parse(jsonData)
        return locArray
    end



    # returns the unit on the temperature (eg °F)
    def get_temperature_unit
        return @my_hash["hourly_units"]["temperature_2m"]
    end

    # returns an array of all times on this forecast
    def get_time_array
        return @my_hash["hourly"]["time"]
    end

    # inside the ["hourly], weatherArray has a 'time' and a 'temperature_2m' array. Both arrays are the same size and the indices correspond -->
    # returns an array of all temperatures on this forecast. Each item is a decimal/float with 1 decimal point
    def get_temperature_array
        return @my_hash["hourly"]["temperature_2m"]
    end


    # returns the maximum temperature for a day
    # day is an int between 0-6. 
    def get_max_temperature_for_day (day)
        return get_temperatures_in_day(day).max
    end

    # returns the maximum temperature for a day
    # day is an int between 0-6. 
    def get_min_temperature_for_day (day)
        return get_temperatures_in_day(day).min
    end


    # returns a url link for creating a bar chart for the highs and lows of the week
    def get_chart_url()
        baseURL="https://image-charts.com/chart?"
        
        #stacked bar chart
        type="bvs"
        size="700x100" 
        minTempArray=get_min_temperatures();
        maxTempArray=get_max_temperatures();

        # eg "26,37,33,19,32,31,20"
        lowData= minTempArray.join(",")
        highData= maxTempArray.join(",")

        # eg °F
        tempUnit=get_temperature_unit();

        lowColor="B2F7FF";
        highColor="FFB454";

        # eg "26°F|37°F|33°F|19°F,32°F|31°F|20°F"
        lowLabels=minTempArray.join(tempUnit+"|")+tempUnit;
        highLabels=maxTempArray.join(tempUnit+"|")+tempUnit;

        #eg https://image-charts.com/chart?cht=bvs&chs=700x100&chd=t:26,37,33,19,32,31,20|50,59,56,37,33,37,42&chco=B2F7FF,FFB454&chl=26°F|37°F|33°F|19°F,32°F|31°F|20°F|26°F|37°F|33°F|19°F,32°F|31°F|20°F
        return baseURL+"cht="+type+"&chs="+size+"&chd=t:"+lowData+"|"+highData+"&chco="+lowColor+","+highColor+"&chl="+lowLabels+"|"+highLabels;

    end

    #returns an array of of length 7 with the minimum temperatures for this week.
    private def get_min_temperatures
        returnArray = Array.new(7)

        for i in 0..6 do
            returnArray[i]=get_min_temperature_for_day(i)
        end

        return returnArray;
    end

    #returns an array of length 7 with the maximum temperatures for this week.
    private def get_max_temperatures
        returnArray = Array.new(7)

        for i in 0..6 do
            returnArray[i]=get_max_temperature_for_day(i)
        end

        return returnArray;
    end

    # returns an array of temperatures for all 24 hours in the specified day.
    # day is an int between 0-6
    private def get_temperatures_in_day (day)
        return get_temperature_array[day*24, 24]
    end
    






end
