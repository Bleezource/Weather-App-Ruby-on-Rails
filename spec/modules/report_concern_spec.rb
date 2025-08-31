require 'rails_helper'

# Dummy class to include the concern for testing
class ReportTestClass
  include ReportConcern
end

RSpec.describe ReportConcern, type: :module do
  let(:existing_location)  { create(:location, id: 1, name: "Hasmark", country: "Denmark", region: "Syddanmark") }
  let(:existing_condition) { create(:weather_condition, id: 1, code: "1100", text: "Rainy", icon: "rain_icon") }
  let(:existing_report) { create(:weather_report, id: 22, location: existing_location, weather_condition: existing_condition, last_updated_at: "2025-03-20T07:36:38.312Z") }
  let(:report_data) do
    {
      "location_id" => existing_location.id,
      "weather_condition_id" => existing_condition.id,
      "feelslike_c" => "15.2".to_f,
      "temp_c" => "23.5".to_f,
      "humidity" => "60".to_i,
      "wind_dir" => "ENE",
      "wind_kph" => "10.5".to_f,
      "gust_kph" => "9.5".to_f,
      "uv" => "2.3".to_f,
      "last_updated_epoch" => "2025-03-20T07:36:38.312Z"
    }
  end

  describe "#find_or_create_report" do
      it "Creates a new report" do
        test_class = ReportTestClass.new
        expect { test_class.find_or_create_report(report_data, existing_location.id, existing_condition.id) }.to change(WeatherReport, :count).by(1)

        report = WeatherReport.find_by(last_updated_at: "2025-03-20T07:36:38.312Z")
        expect(report.temperature).to eq(23.5)
    end

      it "finds existing report" do
        test_class = ReportTestClass.new
        report = existing_report

        # Ensure the report is already in the database then insert
        expect(WeatherReport.count).to eq(1)
        expect { test_class.find_or_create_report(report_data, existing_location.id, existing_condition.id) }.not_to change(WeatherReport, :count)
        expect(test_class.find_or_create_report(report_data, existing_location.id, existing_condition.id)).to eq({ messages: "Succesfully pulled newest weather report for location" })
        expect(report.temperature).to eq(23.5)
      end

      it "returns error if input data is invalid" do
        test_class = ReportTestClass.new
        invalid_report_data = { "code" => "rainy", "text" => "Invalid", "icon" => "invalid_icon" }

        expect { test_class.find_or_create_report(invalid_report_data, existing_location.id, existing_condition.id) }.not_to change(WeatherReport, :count)
        expect(test_class.find_or_create_report(invalid_report_data, existing_location.id, existing_condition.id)).to start_with("Validation errors:")
      end
  end
end
