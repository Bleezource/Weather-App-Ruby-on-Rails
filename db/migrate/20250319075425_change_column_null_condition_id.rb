class ChangeColumnNullConditionId < ActiveRecord::Migration[8.0]
  def change
    change_column_null :weather_reports, :weather_condition_id, false
    add_foreign_key :weather_reports, :weather_conditions
    add_foreign_key :weather_reports, :locations
    add_index(:locations, [:name, :region, :country], unique:true)
    add_index(:weather_conditions, [:code], unique: true)
    add_index(:weather_reports,[:location_id, :last_updated_at], unique: true)
  end
end
