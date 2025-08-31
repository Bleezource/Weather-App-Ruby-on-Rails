module ConditionConcern
  extend ActiveSupport::Concern

  def find_or_create_condition(condition_data)
    condition = WeatherCondition.find_or_create_by(code: condition_data["code"]) do |con|
      con.text = condition_data["text"]
      con.icon = condition_data["icon"]
    end
    if condition.persisted?
      condition.id
    else
      "Validation errors: #{condition.errors.full_messages.join(', ')}"
    end
  end
end
