require 'rails_helper'

RSpec.describe WeatherReportsController, type: :controller do
  let!(:location) { create(:location) }
  let!(:location1) { create(:location, id: 1, name: "Hasmark", country: "Denmark", region: "Syddanmark") }
  let!(:weather_condition) { create(:weather_condition) }
  let!(:weather_report) { create(:weather_report, location: location, weather_condition: weather_condition) }
  let!(:weather_report2) { create(:weather_report, last_updated_at: "233445346", id: 44, temperature: 2.3, location: location, weather_condition: weather_condition) }
  let!(:weather_report3) { create(:weather_report, last_updated_at: "233545346", id: 45, temperature: 2.3, location: location, weather_condition: weather_condition) }
  let!(:incorrect_string) { "123" }
  let!(:incorrect_int) { "abc" }
  let!(:not_a_saved_name) { "Amsternam" }
  let!(:not_a_saved_id) { "56" }
  let(:weather_data) do
    {
      "location" => {
        "name" => "New York",
        "region" => "New York",
        "country" => "USA"
      },
      "current" => {
        "temp_c" => 23.5,
        "feelslike_c" => 15.2,
        "humidity" => 60,
        "wind_dir" => "ENE",
        "wind_kph" => 10.5,
        "gust_kph" => 9.5,
        "uv" => 2.3,
        "last_updated_epoch" => "1235572347",
        "condition" => {
          "text" => "Clear",
          "icon" => "clear_icon",
          "code" => 1192
        }
      }
    }
  end

  describe "before action" do
    describe "check_param_formats" do
      it "Returns an 'unauthorized' when no authorization isn't sent" do
        get :index, params: { location_name: location.name }
        expect(response).to have_http_status(:unauthorized)
      end

      it "Returns an 'unauthorized' when wrong authorization isn't sent" do
        request.env["HTTP_AUTHORIZATION"] = "WrongPassword"
        get :index, params: { location_name: location.name }
        expect(response).to have_http_status(:unauthorized)
      end

      it "throws error at wrong location_name parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { location_name: incorrect_string }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong region parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { page: incorrect_int }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong name parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { limit: incorrect_int }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong id parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { id: incorrect_int }
       expect(response).to have_http_status(:unprocessable_entity)
       expect(response.body).to include("#{I18n.t('errors.int_format')}")
      end
    end
  end

  describe "GET #show" do
  render_views
    it "Finds by id" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :show, params: { id: weather_report.id }, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(weather_report.temperature.to_s)
    end

    it "Return not found if no such location id" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      expect {
        WeatherReport.find(not_a_saved_id)
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe "GET #get_city_report" do
  render_views
     it "Finds by city name" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :show_by_city, params: { location_name: location.name }, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(weather_report.temperature.to_s)
     end

    it "Return not found if no such location name" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      expect {
        WeatherReport.find_by!(location_id: not_a_saved_name)
      }.to raise_error(ActiveRecord::RecordNotFound, /Couldn't find WeatherReport/)
    end

    it "Return not found if no report for city was found" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      expect {
        WeatherReport.find_by!(location_id: location1.name)
      }.to raise_error(ActiveRecord::RecordNotFound, /Couldn't find WeatherReport/)
    end
  end

  describe "GET #index_by_ransack" do
  render_views
    it "when valid filter parameters are passed" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index_by_ransack, params: { q: { temperature_eq: 23.5 } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).map { |report| report['temperature'] }).to eq([ 23.5 ])
    end

    it "returns all weather reports if empty filter" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index_by_ransack, params: { q: {} }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns all weather reports if no filter" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index_by_ransack, params: { q: {} }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end

    it "returns all results if the filter is invalid" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index_by_ransack, params: { q: { id_eq: 100 } }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe "GET #index" do
    render_views
    it "Ensure meta-data is returned" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["weather_reports"].size).to eq(3)
      expect(JSON.parse(response.body)["meta"].size).to eq(4)
    end

    it "Ensure report data structure" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["weather_reports"][0]["report"]["location"].size).to eq(7)
      expect(JSON.parse(response.body)["weather_reports"][0]["report"]["condition"].size).to eq(6)
      expect(JSON.parse(response.body)["weather_reports"][0]["report"]["current"].size).to eq(13)
    end

    it "Page and limit auto set to 0 and 10" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["meta"]["page"]).to eq(0)
      expect(JSON.parse(response.body)["meta"]["per_page"]).to eq(10)
    end

    it "Page and limit auto set to 0 and 10" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, params: { page: 2, limit: 2 }, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["meta"]["page"].to_i).to eq(2)
      expect(JSON.parse(response.body)["meta"]["per_page"].to_i).to eq(2)
    end

  describe "POST #update_city_report" do
    it "updates or creates a weather report and returns a success message" do
      weather_service = instance_double("WeatherApiService")
      allow(weather_service).to receive(:fetch_weather_data).and_return(weather_data)
      allow(WeatherApiService).to receive(:new).and_return(weather_service)

      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      post :update_city_report, params: { location_name: location.name }

      expect(response).to have_http_status(:ok)
      expect(weather_service).to have_received(:fetch_weather_data)
    end

    it "returns a bad request error message" do
      allow_any_instance_of(WeatherApiService).to receive(:fetch_weather_data).and_return({ error: "Weather data fetch failed" })

      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      post :update_city_report, params: { location_name: location.name }

      expect(response).to have_http_status(:bad_request)
      expect(JSON.parse(response.body)["error"]).to eq("Weather data fetch failed")
    end

    it "finds or creates the location and condition and returns a success message" do
      weather_service = instance_double("WeatherApiService")
      allow(weather_service).to receive(:fetch_weather_data).and_return(weather_data)
      allow(WeatherApiService).to receive(:new).and_return(weather_service)
      allow(controller).to receive(:find_or_create_location).and_return(location.id)
      allow(controller).to receive(:find_or_create_condition).and_return(weather_condition.id)

      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      post :update_city_report, params: { location_name: location.name }

      expect(response).to have_http_status(:ok)
    end

    context "when the location creation fails" do
      it "returns an error message" do
        weather_service = instance_double("WeatherApiService")
        allow(weather_service).to receive(:fetch_weather_data).and_return(weather_data)
        allow(WeatherApiService).to receive(:new).and_return(weather_service)
        allow(controller).to receive(:find_or_create_location).and_return("Validation errors: #{location.errors.full_messages.join(', ')}")

        request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
        post :update_city_report, params: { location_name: location.name }

        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end
end
