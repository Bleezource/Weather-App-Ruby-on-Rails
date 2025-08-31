require 'rails_helper'
require 'webmock/rspec'

RSpec.describe WeatherApiService, type: :service do
  let(:location_name) { "New York" }
  let(:weather_api_url) { "#{EnvConf.weather_api_url}?key=#{EnvConf.x_api_key}&q=#{location_name}" }
  let(:weather_report) { create(:weather_report, location: location) }

  before do
    WebMock.disable_net_connect!(allow_localhost: true)
  end

  describe "#fetch_weather_data" do
    it "Simulates successful API call" do
      mock_response = WeatherApiFactory.generate(location_name)
      stub_request(:get, "http://api.weatherapi.com/v1/current.json?key=771b90914d6f4a0cac0113517251703&q=New%20York").
        with(
          headers: {
          'Accept'=>'*/*',
          'Accept-Encoding'=>'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
          'User-Agent'=>'Ruby'
          }).
      to_return(status: 200, body: mock_response.to_json, headers: { 'Content-Type' => 'application/json' })
      service = WeatherApiService.new
      weather_data = service.fetch_weather_data(location_name)

      expect(weather_data).to be_a(Hash)
      expect(weather_data["current"]["temp_c"]).to eq(25.3)
    end

    it "Simulate an API error" do
      stub_request(:get, "http://api.weatherapi.com/v1/current.json?key=771b90914d6f4a0cac0113517251703&q=New%20York").
        with(
        headers: {
          'Accept'=>'*/*',
          'Accept-Encoding'=>'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
          'User-Agent'=>'Ruby'
      }).
      to_return(status: 404, body: '{"error": "Not Found"}', headers: { 'Content-Type' => 'application/json' })
      service = WeatherApiService.new
      weather_data = service.fetch_weather_data(location_name)

      expect(weather_data).to have_key(:error)
      expect(weather_data[:error]).to eq(I18n.t("errors.city_not_found"))
    end
  end
end
