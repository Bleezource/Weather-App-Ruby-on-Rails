class CreateWeatherReports < ActiveRecord::Migration[8.0]
  def change
    create_table :weather_reports do |t|
      t.integer :location_id
      t.integer :temperature
      t.string :wind_direction
      t.integer :wind_kph
      t.integer :humidity
      t.integer :feels_like_temperature
      t.float :uv_index
      t.integer :gust_kph
      t.integer :weather_condition_id
      t.string :last_updated_at

      t.timestamps
    end
  end
end
