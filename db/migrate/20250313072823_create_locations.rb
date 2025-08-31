class CreateLocations < ActiveRecord::Migration[8.0]
  def change
    create_table :locations do |t|
      t.string :name, limit: 100
      t.string :region
      t.string :country, limit: 100
      t.string :timezone

      t.timestamps
    end
  end
end
