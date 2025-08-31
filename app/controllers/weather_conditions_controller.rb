class WeatherConditionsController < ApplicationController
    before_action :check_authentication
    before_action :check_param_formats

    # GET /weather_conditions or /weather_conditions.json
    def index
        @weatherConditions = WeatherCondition.all
        render json: @weatherConditions
    end

    # GET /weather_conditions/1 or /weather_conditions/1.json
    def show
        @weatherCondition = WeatherCondition.find_by_sql([ "SELECT * FROM weather_conditions WHERE id = ?", params[:id] ]).first
        return render json: { error: "Condition not found" }, status: :not_found if @weatherCondition.nil?
        render json: @weatherCondition
    end

    private
        # Only allow a list of trusted parameters through.
        def weather_condition_params
            params.expect(weather_condition: [ :id ])
        end

        # Check formats for all parameters
        def check_param_formats
          if params[:id].present?
            check_int_format(params[:id], "Id")
          end
        end
end
