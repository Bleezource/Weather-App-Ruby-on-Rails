class ChangeCountryInLocationToNotNull < ActiveRecord::Migration[8.0]
  def change
    change_column_null :locations, :name, false
    change_column_null :locations, :country, false
    change_column_null :weather_conditions, :text, false
    change_column_null :weather_conditions, :icon, false
    change_column_null :weather_reports, :location_id, false
  end
end