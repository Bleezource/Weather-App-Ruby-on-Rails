json.array!(@weather_reports) do |report|
  json.id report.id
  json.location_id report.location_id
  json.weather_condition_id report.weather_condition_id
  json.temperature report.temperature
  json.wind_direction report.wind_direction
  json.wind_kph report.wind_kph
  json.humidity report.humidity
  json.feels_like_temperature report.feels_like_temperature
  json.uv_index report.uv_index
  json.gust_kph report.gust_kph
  json.last_updated_at report.last_updated_at
  json.created_at report.created_at
  json.updated_at report.updated_at
end
