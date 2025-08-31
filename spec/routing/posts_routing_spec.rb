# spec/routing/routes_routing_spec.rb
require 'rails_helper'

RSpec.describe 'Routes routing', type: :routing do
  # Test routes for locations
  it 'routes to #index for locations' do
     expect(get: '/locations', as: :json).to route_to('locations#index')
  end

  it 'routes to #show for locations' do
     expect(get: '/locations/1', as: :json).to route_to('locations#show', id: '1')
  end

  # Test routes for weather_conditions
  it 'routes to #index for weather_conditions' do
     expect(get: '/weather_conditions', as: :json).to route_to('weather_conditions#index')
  end

  it 'routes to #show for weather_conditions' do
     expect(get: '/weather_conditions/1', as: :json).to route_to('weather_conditions#show', id: '1')
  end

  # Test routes for weather_reports
  it 'routes to #index for weather_reports' do
     expect(get: '/weather_reports', as: :json).to route_to('weather_reports#index')
  end

  it 'routes to #show for weather_reports' do
     expect(get: '/weather_reports/1', as: :json).to route_to('weather_reports#show', id: '1')
  end

  # Test custom routes
  it 'routes to #show_by_city for weather_reports' do
     expect(get: '/weather_reports/city/London', as: :json).to route_to('weather_reports#show_by_city', location_name: 'London')
  end

  it 'routes to #update_city_report for weather_reports' do
     expect(post: '/weather_reports/city/London', as: :json).to route_to('weather_reports#update_city_report', location_name: 'London')
  end

  it 'routes to #index_by_ransack for weather_reports' do
     expect(get: '/weather_reports/search/by_ransack', as: :json).to route_to('weather_reports#index_by_ransack')
  end

  it 'routes to #show_by_name for locations' do
     expect(get: '/locations/city/London', as: :json).to route_to('locations#show_by_name', name: 'London')
  end
end
