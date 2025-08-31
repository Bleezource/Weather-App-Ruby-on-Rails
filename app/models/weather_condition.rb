class WeatherCondition < ApplicationRecord
  # Set condition to null in reports with destroyed conditions
  has_many :weather_reports, dependent: :destroy

  validates :code, numericality: { only_integer: true, message: "must be an integer" }

  validates :text, presence: true
  validates :icon, presence: true
end
