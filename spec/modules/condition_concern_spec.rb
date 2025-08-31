require 'rails_helper'

# Dummy class to include the concern for testing
class ConditionTestClass
  include ConditionConcern
end

RSpec.describe ConditionConcern, type: :module do
  let(:condition_data) { { "code" => 1100, "text" => "Rainy", "icon" => "rain_icon" } }
  let(:existing_condition) { create(:weather_condition, code: 1100, text: "Rainy", icon: "rain_icon") }

  describe "#find_or_create_condition" do
    context "when the condition doesn't exist" do
      it "creates a new condition and returns its id" do
        test_class = ConditionTestClass.new
        # Ensure no existing condition before test
        expect { test_class.find_or_create_condition(condition_data) }.to change(WeatherCondition, :count).by(1)

        # The returned value should be the id of the newly created condition
        condition = WeatherCondition.find_by(code: "1100")
        expect(test_class.find_or_create_condition(condition_data)).to eq(condition.id)
      end
    end

    context "when the condition already exists" do
      it "finds the existing condition and returns its id" do
        test_class = ConditionTestClass.new
        condition = existing_condition

        # Ensure the condition is in the database
        expect(WeatherCondition.count).to eq(1)

        # Call the method, should not create a new entry
        expect { test_class.find_or_create_condition(condition_data) }.not_to change(WeatherCondition, :count)

        # The returned value should be the id of the existing condition
        expect(test_class.find_or_create_condition(condition_data)).to eq(condition.id)
      end
    end

    context "when the condition creation fails" do
      it "returns nil if the condition cannot be created" do
        test_class = ConditionTestClass.new
        invalid_condition_data = { "code" => "rainy", "text" => "Invalid", "icon" => "invalid_icon" }

        # Ensure no condition is created if the data is invalid
        expect { test_class.find_or_create_condition(invalid_condition_data) }.not_to change(WeatherCondition, :count)

        # The method should return nil since the creation failed
        expect(test_class.find_or_create_condition(invalid_condition_data)).to start_with("Validation errors:")
      end
    end
  end
end
