class Location < ApplicationRecord
  # Destroy reports with destroyed conditions
  has_many :weather_reports, dependent: :destroy

  validates :name, presence: true
  validates :country, presence: true

  validates :name, format: { with: /\A[a-zA-Z\s]+\z/, message: "must only contain letters A-Z or a-z" }
  validates :region, format: { with: /\A[a-zA-Z\s]+\z/, message: "must only contain letters A-Z or a-z" }
  validates :country, format: { with: /\A[a-zA-Z\s]+\z/, message: "must only contain letters A-Z or a-z" }
end
