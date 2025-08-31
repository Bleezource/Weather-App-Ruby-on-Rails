require "httparty" # If you get an error here, you most likely need to install the gem.

class WeatherReportsController < ApplicationController
    include LocationConcern
    include ConditionConcern
    include ReportConcern
    before_action :check_authentication
    before_action :check_param_formats
    before_action :initialize_weather_service, only: [ :update_city_report ]

# GET /weather_reports or /weather_reports.json
def index
    @locations = Location.all
    @weatherConditions = WeatherCondition.all
    @weather_reports_with_data = []
    @weatherReports = WeatherReport.page(params[:page]||0).per(params[:limit]||10)

    @weatherReports.each do |weather_report|
        location = @locations.find { |loc| loc.id == weather_report.location_id }
        condition = @weatherConditions.find { |con| con.id == weather_report.weather_condition_id }

        if location && condition
            @weather_reports_with_data << {
                report: {
                    location: location,
                    condition: condition,
                    current: weather_report
                }
            }
        end
    end
end

def index_by_ransack
    filtered_params = params[:q].nil? ? {} : params[:q]
    @q = WeatherReport.ransack(filtered_params)
    @weatherReports = @q.result(destinct: true)
end

def show
    @weatherReport = WeatherReport.find(params[:id])
end

# GET /weather_reports/1 or /weather_reports/1.json
def show_by_city
  @location = Location.find_by!("lower(name) = ?", params[:location_name].strip.downcase)
  @weatherReport = WeatherReport.find_by!(location_id: @location.id)
end

# POST /weather_reports/city_name or /weather_reports/city_name.json
def update_city_report
    weather_data = @weather_service.fetch_weather_data(params[:location_name])
    if weather_data[:error]
      render json: { error: weather_data[:error] }, status: :bad_request
      return
    end

    location_id = find_or_create_location(weather_data["location"])
    return render json: location_id, status: :bad_request unless location_id.is_a?(Integer)

    condition_id = find_or_create_condition(weather_data["current"]["condition"])
    return render json: condition_id, status: :bad_request unless condition_id.is_a?(Integer)

    return_message = find_or_create_report(weather_data["current"], location_id, condition_id)
    render json: return_message, status: :ok
end

private
    # Only allow a list of trusted parameters through.
    def weather_report_params
        params.expect(weather_report: [ :id, :location_name, :page, :per_page ])
    end

    def initialize_weather_service
        @weather_service = WeatherApiService.new
    end

    # Check formats for all parameters
    def check_param_formats
      if params[:id].present?
        check_int_format(params[:id], "Id")
      end
      if params[:location_name].present?
        check_a_z_string_format(params[:location_name], "City")
      end
      if params[:page].present?
        check_int_format(params[:page], "Page")
      end
      if params[:limit].present?
        check_int_format(params[:limit], "Limit")
      end
    end
end
