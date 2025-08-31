class LocationsController < ApplicationController
    before_action :check_authentication
    before_action :check_param_formats

    # GET /locations or /locations.json
    def index
      @locations = Location.all
    end

    # GET /locations?region="Syddanmark" or /locations.json
    def index
      @locations = Location.all

      if params[:country].present?
        @locations = @locations.where(country: params[:country])
      end

      if params[:region].present?
        @locations = @locations.where(region: params[:region])
      end
    end

    # GET /locations/1 or /locations/1.json
    def show
      @location = Location.find(params[:id])
    end

    # GET /locations/1 or /locations/1.json
    def show_by_name
      @location = Location.all.where("lower(name) = ?", params.expect(:name).downcase).first
      if @location.nil?
        render json: { error: "Location not found" }, status: :not_found
      end
    end

    private
        # Only allow a list of trusted parameters through.
        def location_params
            params.expect(location: [ :id, :region, :country, :name ])
        end

        # Check formats for all parameters
        def check_param_formats
          if params[:country].present?
            check_a_z_string_format(params[:country], "Country")
          end
          if params[:name].present?
            check_a_z_string_format(params[:name], "Name")
          end
          if params[:region].present?
            check_a_z_string_format(params[:region], "Region")
          end
          if params[:id].present?
            check_int_format(params[:id], "Id")
          end
        end
end
