FactoryBot.define do
  factory :weather_condition do
    text { "Sunny" }
    code { 1000 }
    icon { "//cdn.weatherapi.com/weather/64x64/day/116.png" }
  end
end
