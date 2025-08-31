Rails.application.routes.draw do
  resources :locations, only: [ :index, :show ]
  resources :weather_conditions, only: [ :index, :show ]
  resources :weather_reports, only: [ :index, :show ]

  # get "locations(/:page(/:per_page))", to: "locations#index", as: :paginated_index
  get "weather_reports/city/:location_name", to: "weather_reports#show_by_city", as: :getCityWeatherReport
  post "weather_reports/city/:location_name", to: "weather_reports#update_city_report", as: :updateCityWeatherReport
  get "weather_reports/search/by_ransack", to: "weather_reports#index_by_ransack", as: :indexByRansack
  get "locations/city/:name", to: "locations#show_by_name", as: :showByName

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
