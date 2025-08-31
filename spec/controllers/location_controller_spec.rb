require 'rails_helper'

RSpec.describe LocationsController, type: :controller do
  let!(:location1) { create(:location, id: 1, name: "Hasmark", country: "Denmark", region: "Syddanmark") }
  let!(:location2) { create(:location, id: 2, name: "Aalborg", country: "Denmark", region: "Midtjylland") }
  let!(:location3) { create(:location, id: 3, name: "Newyork", country: "America", region: "Newyork") }
  let!(:location4) { create(:location, id: 4, name: "Odense", country: "Denmark", region: "Syddanmark") }
  let!(:incorrect_string) { "123" }
  let!(:incorrect_int) { "abc" }
  let!(:not_a_saved_country) { "Poland" }
  let!(:not_a_saved_name) { "Amsternam" }
  let!(:not_a_saved_id) { "56" }

  describe "before action" do
    describe "check_param_formats" do
      it "Returns an 'unauthorized' when no authorization isn't sent" do
        get :index, params: { country: location1.country }
        expect(response).to have_http_status(:unauthorized)
      end

      it "Returns an 'unauthorized' when wrong authorization isn't sent" do
        request.env["HTTP_AUTHORIZATION"] = "WrongPassword"
        get :index, params: { country: location1.country }
        expect(response).to have_http_status(:unauthorized)
      end

      it "throws error at wrong country parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { country: incorrect_string }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong region parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { region: incorrect_string }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong name parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { name: incorrect_string }
       expect(response).to have_http_status(:unprocessable_entity)
      end

      it "throws error at wrong id parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :index, params: { id: incorrect_int }
       expect(response).to have_http_status(:unprocessable_entity)
       expect(response.body).to include("#{I18n.t('errors.int_format')}")
      end
    end
  end

  describe "GET #index" do
    render_views
    it "Returns all 4 elements when unfiltered" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(4)
    end

    it "Filters correctly by country" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, params: { country: location1.country }, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(3)
    end

    it "Filters correctly by region" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, params: { region: location1.region }, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(2)
    end

    it "Returns ok if no results found" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :index, params: { region: location1.region, country: not_a_saved_country }, as: :json
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body).length).to eq(0)
    end
  end

  describe "GET #show" do
  render_views
    it "Finds by id" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :show, params: { id: location1.id }, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(location1.name)
    end

    it "Return not found if no such location id" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      expect {
        Location.find(not_a_saved_id)
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe "GET #show_by_name" do
  render_views
    it "Finds by name" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :show_by_name, params: { name: location1.name }, as: :json
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(location1.id.to_s)
    end

    it "Return not found if no such location id" do
      request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
      get :show_by_name, params: { name: not_a_saved_name }
      expect(response).to have_http_status(:not_found)
    end
  end
end
