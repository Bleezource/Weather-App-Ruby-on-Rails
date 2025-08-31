class EnvConf
  class << self
    def authentication_pass
      ENV["AUTHENTICATION_PASSWORD"] || "PrepareForTroubleAndMakeItDouble"
    end

    def rails_max_threads
      ENV["RAILS_MAX_THREADS"].presence || 2
    end

    def weather_api_key
      ENV["WEATHER_API_KEY"].presence || "771b90914d6f4a0cac0113517251703"
    end

    def weather_api_url
      ENV["WEATHER_API_URL"].presence || "http://api.weatherapi.com/v1/current.json"
    end
  end
end
