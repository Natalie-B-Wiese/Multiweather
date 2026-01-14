Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  resources :forecasts

  #resource :geocoder only: [:new, :create]
  #resolve("Geocoder") { [:geocoder] }

  #GET	/geocoder/new	geocoders#new	return an HTML form for creating the geocoder
  #POST	/geocoder	geocoders#create	create the new geocoder
  #GET	/geocoder	geocoders#show	display the one and only geocoder resource (not needed?)
  #GET	/geocoder/edit	geocoders#edit	return an HTML form for editing the geocoder (not needed?)
  #PATCH/PUT	/geocoder	geocoders#update	update the one and only geocoder resource (not needed)
  #DELETE	/geocoder	geocoders#destroy	delete the geocoder resource (not needed)




  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
