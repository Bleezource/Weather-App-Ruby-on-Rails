FactoryBot.define do
  factory :weather_report do
    id { 22 }
    location_id { 1 }
    weather_condition_id { 1 }
    feels_like_temperature { 15.2 }
    temperature { 23.5 }
    humidity { 60 }
    wind_direction { "ENE" }
    wind_kph { 10.5 }
    gust_kph { 9.5 }
    uv_index { 2.3 }
    last_updated_at { "2025-03-20T07:36:38.312Z" }
  end
end
