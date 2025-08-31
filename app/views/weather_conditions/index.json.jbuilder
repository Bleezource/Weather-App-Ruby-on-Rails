  json.array!(@weather_conditions) do |condition|
    json.id condition.id
    json.text condition.text
    json.icon condition.icon
    json.code condition.code
    json.created_at condition.created_at
    json.updated_at condition.updated_at
  end
