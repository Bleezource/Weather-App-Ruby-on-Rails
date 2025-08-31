require 'rails_helper'

RSpec.describe WeatherConditionsController, type: :controller do
  let!(:weather_condition) { create(:weather_condition, id: 1, text: "Mist", code: 1000) }
  let!(:weather_condition1) { create(:weather_condition, id: 2, text: "Rain", code: 1001) }
  let!(:weather_condition2) { create(:weather_condition, id: 3, text: "Sun", code: 1002) }
  let!(:incorrect_int) { "abc" }
  let!(:not_a_saved_id) { "56" }

  describe "before action" do
    describe "check_param_formats" do
      it "Returns an 'unauthorized' when no authorization isn't sent" do
        get :index
        expect(response).to have_http_status(:unauthorized)
      end

      it "Returns an 'unauthorized' when wrong authorization isn't sent" do
        request.env["HTTP_AUTHORIZATION"] = "WrongPassword"
        get :index
        expect(response).to have_http_status(:unauthorized)
      end

      it "throws error at wrong id parameter format" do
       request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
       get :show, params: { id: incorrect_int }
       expect(response).to have_http_status(:unprocessable_entity)
       expect(response.body).to include("#{I18n.t('errors.int_format')}")
      end
    end

    describe "GET #show" do
      it "return ok at good country parameter formats" do
        request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
        get :show, params: { id: weather_condition.id }
        expect(response).to have_http_status(:ok)
        expect(response.body).to include(weather_condition.text)
       end

       it "Return not found if no such location id" do
        request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
        get :show, params: { id: not_a_saved_id }
        expect(response).to have_http_status(:not_found)
      end
    end

    describe "GET #index" do
      it "Returns all 3 elements when unfiltered" do
        request.env["HTTP_AUTHORIZATION"] = EnvConf.authentication_pass
        get :index
        expect(response).to have_http_status(:ok)
        expect(JSON.parse(response.body).length).to eq(3)
      end
    end
  end
end
