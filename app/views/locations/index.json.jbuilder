  json.array!(@locations) do |location|
    json.id location.id
    json.name location.name
    json.region location.region
    json.country location.country
    json.timezone location.timezone
    json.created_at location.created_at
    json.updated_at location.updated_at
  end
