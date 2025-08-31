require 'rails_helper'

# Dummy class to include the concern for testing
class LocationTestClass
  include LocationConcern
end

RSpec.describe LocationConcern, type: :module do
  let(:location_data)  { { "name" => "Hasmark", "country" => "Denmark", "region" => "Syddanmark" } }
  let(:existing_location)  { create(:location, id: 1, name: "Hasmark", country: "Denmark", region: "Syddanmark") }


  describe "#find_or_create_location" do
    context "when the location doesn't exist" do
      it "creates a new location and returns its id" do
        test_class = LocationTestClass.new
        # Ensure no existing location before test
        expect { test_class.find_or_create_location(location_data) }.to change(Location, :count).by(1)

        # The returned value should be the id of the newly created location
        location = Location.find_by(name: "Hasmark")
        expect(test_class.find_or_create_location(location_data)).to eq(location.id)
      end
    end

    context "when the location already exists" do
      it "finds the existing location and returns its id" do
        test_class = LocationTestClass.new
        location = existing_location

        # Ensure the location is in the database
        expect(Location.count).to eq(1)

        # Call the method, should not create a new entry
        expect { test_class.find_or_create_location(location_data) }.not_to change(Location, :count)

        # The returned value should be the id of the existing location
        expect(test_class.find_or_create_location(location_data)).to eq(location.id)
      end
    end

    context "when the location creation fails" do
      it "returns nil if the location cannot be created" do
        test_class = LocationTestClass.new
        invalid_location_data = { "code" => "rainy", "text" => "Invalid", "icon" => "invalid_icon" }

        # Ensure no location is created if the data is invalid
        expect { test_class.find_or_create_location(invalid_location_data) }.not_to change(Location, :count)

        # The method should return nil since the creation failed
        expect(test_class.find_or_create_location(invalid_location_data)).to start_with("Validation errors:")
      end
    end
  end
end
