class ForecastsController < ApplicationController

    def index
        @forecasts=Forecast.all
        @newForecast=Forecast.new()
    end



    def create

        #this is an associative array which will hold :name, :latitude, :longitude
        # it will stay as nil if the forecast could not be created
        data=nil

        error=nil

        #user entered an ip address
        if params[:ip].present?
            puts "Creating a forecast from an ip address"
            ip_address=params[:ip];
            jsonData=Forecast.get_json_from_ip_address(ip_address)
            
            if jsonData['error']
                error=jsonData['reason']
            else
                data=Forecast.get_data_from_ip(jsonData)
            end

        elsif params[:address].present?
            puts "Creating a forecast from an address"
            address=params[:address]
            
            jsonData=Forecast.get_json_from_address(address)

            # if limit was reached for geocode
            if ((jsonData['distance']).to_s.include?("Throttled!"))
                error="The geocode limit was reached. Try again later."

            elsif (jsonData['matches']==nil)
                error="Could not find location."
            else
                # no errors
                data=Forecast.get_data_from_address(jsonData)
            end

        else
            error="You must enter an ip address or an address."
        end


        #if data is not nil, there are no errors so create the object
        if data
            #create and saves the forecast
            forecast = Forecast.create!(name: data[:name], latitude: data[:latitude], longitude: data[:longitude])

            respond_to do |format|
                format.turbo_stream do
                    render turbo_stream: turbo_stream.append(:forecasts, partial: "forecasts/forecast",
                    locals: { forecast: forecast })
                end

                format.html { redirect_to forecasts_url, notice: "Location was successfully created" }
            end

        else
            @newForecast=Forecast.new()

            #if there was an error, display it
            @newForecast.errors.add(:base, error)

            render :index, status: :unprocessable_entity

        end

        


    end


    

    # DELETE /forecasts/1 or /forecasts/1.json
    def destroy
        @forecast=Forecast.find(params[:id])
        #@forecast.destroy!
        @forecast.destroy

        respond_to do |format|
            #format.html { redirect_to forecasts_path, notice: "Forecast was successfully destroyed.", status: :see_other }
            #format.json { head :no_content }

            format.turbo_stream { render turbo_stream: turbo_stream.remove(@forecast) }
            format.html         { redirect_to forecasts_path }
        end


    end

    # this is not being used
    private def forecast_params
        #params.expect(user: [:username, :email, :password])
        params.expect(:ip, :address)
    end


end
