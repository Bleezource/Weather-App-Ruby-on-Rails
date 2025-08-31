class WeatherReport < ApplicationRecord
  belongs_to :location
  belongs_to :weather_condition

  validates :location, presence: true
  validates :weather_condition, presence: true

  validates :location_id, numericality: { only_integer: true, message: "must be an integer" }
  validates :weather_condition_id, numericality: { only_integer: true, message: "must be an integer" }
  validates :humidity, numericality: { only_integer: true, message: "must be an integer" }
  validates :temperature, numericality: true
  validates :feels_like_temperature, numericality: true
  validates :wind_kph, numericality: true
  validates :gust_kph, numericality: true
  validates :uv_index, numericality: true
  validates :wind_direction, format: { with: /\A[a-zA-Z]+\z/, message: "must only contain letters A-Z or a-z" }

  validates :location_id, presence: true
  validates :weather_condition_id, presence: true
  validates :last_updated_at, presence: true

  def self.ransackable_attributes(auth_object = nil)
    [
      "temperature", "humidity", "wind_direction", "uv_index"
    ]
  end

  def self.ransackable_associations(auth_object = nil)
    [
      "temperature", "humidity", "wind_direction", "uv_index"
    ]
  end
end
