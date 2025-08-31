FactoryBot.define do
  factory :location do
    name { Faker::Address.city }
    region { "New York" }
    country { "United States" }
    timezone { "America/New_York" }
  end
end
