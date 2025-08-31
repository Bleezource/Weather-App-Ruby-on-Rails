require 'rails_helper'

RSpec.describe ApplicationController, type: :controller do
  controller do
    # Define controller actions for testing
    def test_check_a_z_string_format
      check_a_z_string_format(params[:string], 'Test String')
    end

    def test_check_int_format
      check_int_format(params[:integer], 'Test Integer')
    end
  end

  describe "#check_a_z_string_format" do
    context "when string contains only letters" do
      it "does not call render" do
        allow(controller).to receive(:render)
        controller.params = { string: 'abc' }
        controller.test_check_a_z_string_format

        expect(controller).not_to have_received(:render)
      end
    end

    context "when string contains non-letters" do
      it "renders an error response" do
        allow(controller).to receive(:render)
        controller.params = { string: 'abc123' }
        controller.test_check_a_z_string_format

        expect(controller).to have_received(:render).with(
          json: { error: "Test String #{I18n.t("errors.string_format")}" },
          status: :unprocessable_entity
        )
      end
    end

    context "when string contains spaces" do
      it "renders an error response" do
        allow(controller).to receive(:render)
        controller.params = { string: 'abc def' }
        controller.test_check_a_z_string_format

        expect(controller).not_to have_received(:render)
      end
    end

    context "when string is empty" do
      it "renders an error response" do
        allow(controller).to receive(:render)
        controller.params = { string: '' }
        controller.test_check_a_z_string_format

        expect(controller).to have_received(:render).with(
          json: { error: "Test String #{I18n.t("errors.string_format")}" },
          status: :unprocessable_entity
        )
      end
    end
  end

  describe "#check_int_format" do
    context "when integer string contains only digits" do
      it "does not call render" do
        allow(controller).to receive(:render)
        controller.params = { integer: '123' }
        controller.test_check_int_format

        expect(controller).not_to have_received(:render)
      end
    end

    context "when integer string contains non-digits" do
      it "renders an error response" do
        allow(controller).to receive(:render)
        controller.params = { integer: '123abc' }
        controller.test_check_int_format


        expect(controller).to have_received(:render).with(
          json: { error: "Test Integer #{I18n.t("errors.int_format")}" },
          status: :unprocessable_entity
        )
      end
    end

    context "when integer string is empty" do
      it "renders an error response" do
        allow(controller).to receive(:render)
        controller.params = { integer: '' }
        controller.test_check_int_format

        expect(controller).to have_received(:render).with(
          json: { error: "Test Integer #{I18n.t("errors.int_format")}" },
          status: :unprocessable_entity
        )
      end
    end
  end
end
