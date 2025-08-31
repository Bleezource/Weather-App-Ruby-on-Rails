module ReportConcern
  extend ActiveSupport::Concern

  def find_or_create_report(report_data, location_id, condition_id)
    weather_report = WeatherReport.find_or_create_by(location_id: location_id, last_updated_at: report_data["last_updated_epoch"]) do |report|
      report.temperature = report_data["temp_c"]
      report.wind_direction = report_data["wind_dir"]
      report.wind_kph = report_data["wind_kph"]
      report.humidity = report_data["humidity"]
      report.feels_like_temperature = report_data["feelslike_c"]
      report.uv_index = report_data["uv"]
      report.gust_kph = report_data["gust_kph"]
      report.weather_condition_id = condition_id
    end
    if weather_report.persisted?
      { messages: "Succesfully pulled newest weather report for location" }
    else
      "Validation errors: #{weather_report.errors.full_messages.join(', ')}"
    end
  end
end
