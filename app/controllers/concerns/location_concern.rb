module LocationConcern
  extend ActiveSupport::Concern

  def find_or_create_location(location_data)
    location = Location.find_or_create_by(name: location_data["name"], region: location_data["region"], country: location_data["country"]) do |loc|
    loc.timezone = location_data["tz_id"]
    end

    if location.persisted?
      location.id
    else
      "Validation errors: #{location.errors.full_messages.join(', ')}"
    end
  end
end
