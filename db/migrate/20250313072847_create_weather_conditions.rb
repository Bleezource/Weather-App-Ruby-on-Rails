class CreateWeatherConditions < ActiveRecord::Migration[8.0]
  def change
    create_table :weather_conditions do |t|
      t.string :text, limit: 255
      t.string :icon, limit: 255
      t.integer :code

      t.timestamps
    end
  end
end
