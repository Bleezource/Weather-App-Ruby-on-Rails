class ChangeTemperatureTypeInWeatherReports < ActiveRecord::Migration[8.0]
  def change
    change_column :weather_reports, :temperature, :float
    change_column :weather_reports, :feels_like_temperature, :float
    change_column :weather_reports, :wind_kph, :float
    change_column :weather_reports, :gust_kph, :float
  end
end
