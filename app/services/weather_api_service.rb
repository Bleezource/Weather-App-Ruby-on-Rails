class WeatherApiService
  def fetch_weather_data(location_name)
    @url = URI("#{EnvConf.weather_api_url}?key=#{EnvConf.weather_api_key}&q=#{location_name}")
    response = HTTParty.get(@url)
    if response.code != 200
      return { error: I18n.t("errors.city_not_found") }
    end

    # Parse the response if the status code is 200
    JSON.parse(response.body)
  end
end
