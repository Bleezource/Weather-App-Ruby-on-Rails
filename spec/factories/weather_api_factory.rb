class WeatherApiFactory
  def self.generate(location_name)
    location = create_mock_location(location_name)
    weather_condition = create_mock_weather_condition

    {
      "location" => location,
      "current" => generate_mock_current_data(weather_condition)
    }
  end

  private

  def self.create_mock_location(location_name)
    {
      "name" => location_name,
      "region" => "New York",
      "country" => "United States of America",
      "lat" => 40.71,
      "lon" => -74.01,
      "tz_id" => "America/New_York",
      "localtime_epoch" => 1658522976,
      "localtime" => "2022-07-22 16:49"
    }
  end

  def self.create_mock_weather_condition
    {
      "text" => "Partly cloudy",
      "icon" => "//cdn.weatherapi.com/weather/64x64/day/116.png",
      "code" => 1003
    }
  end

  def self.generate_mock_current_data(weather_condition)
    {
      "last_updated_epoch" => 1658522700,
      "last_updated" => "2022-07-22 16:45",
      "temp_c" => 25.3,
      "temp_f" => 93.9,
      "is_day" => 1,
      "condition" => weather_condition,
      "wind_mph" => 16.1,
      "wind_kph" => 25.9,
      "wind_degree" => 180,
      "wind_dir" => "S",
      "pressure_mb" => 1011,
      "pressure_in" => 29.85,
      "precip_mm" => 0,
      "precip_in" => 0,
      "humidity" => 31,
      "cloud" => 75,
      "feelslike_c" => 37,
      "feelslike_f" => 98.6,
      "vis_km" => 16,
      "vis_miles" => 9,
      "uv" => 8,
      "gust_mph" => 11.6,
      "gust_kph" => 18.7,
      "air_quality" => {
        "co" => 293.70001220703125,
        "no2" => 18.5,
        "o3" => 234.60000610351562,
        "so2" => 12,
        "pm2_5" => 13.600000381469727,
        "pm10" => 15,
        "us-epa-index" => 1,
        "gb-defra-index" => 2
      }
    }
  end
end
