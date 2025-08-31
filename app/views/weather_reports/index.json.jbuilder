json.weather_reports @weather_reports_with_data do |report_data|
  json.report do
    json.location do
      json.id report_data[:report][:location].id
      json.name report_data[:report][:location].name
      json.region report_data[:report][:location].region
      json.country report_data[:report][:location].country
      json.timezone report_data[:report][:location].timezone
      json.created_at report_data[:report][:location].created_at
      json.updated_at report_data[:report][:location].updated_at
    end

    json.condition do
      json.id report_data[:report][:condition].id
      json.text report_data[:report][:condition].text
      json.icon report_data[:report][:condition].icon
      json.code report_data[:report][:condition].code
      json.created_at report_data[:report][:condition].created_at
      json.updated_at report_data[:report][:condition].updated_at
    end

    json.current do
      json.id report_data[:report][:current].id
      json.location_id report_data[:report][:current].location_id
      json.temperature report_data[:report][:current].temperature
      json.wind_direction report_data[:report][:current].wind_direction
      json.wind_kph report_data[:report][:current].wind_kph
      json.humidity report_data[:report][:current].humidity
      json.feels_like_temperature report_data[:report][:current].feels_like_temperature
      json.uv_index report_data[:report][:current].uv_index
      json.gust_kph report_data[:report][:current].gust_kph
      json.weather_condition_id report_data[:report][:current].weather_condition_id
      json.last_updated_at report_data[:report][:current].last_updated_at
      json.created_at report_data[:report][:current].created_at
      json.updated_at report_data[:report][:current].updated_at
    end
  end
end

json.meta do
  json.total_count WeatherReport.count
  json.page params[:page] || 0
  json.per_page params[:limit] || 10
  json.total_pages @weatherReports.total_pages
end
