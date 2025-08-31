class ApplicationController < ActionController::API
  def check_a_z_string_format(string_to_check, variable_name)
    unless string_to_check.strip =~ /\A[a-zA-Z\s]+\z/
      render json: { error: "#{variable_name} #{I18n.t("errors.string_format")}" }, status: :unprocessable_entity
    end
  end

  def check_int_format(variable_to_check, variable_name)
    unless variable_to_check.strip =~ /\A\d+\z/
      render json: { error: "#{variable_name} #{I18n.t("errors.int_format")}" }, status: :unprocessable_entity
    end
  end

  # Check authentication
  def check_authentication
    unless EnvConf.authentication_pass == request.env["HTTP_AUTHORIZATION"]
      render json: { error: "Not Authorized" }, status: :unauthorized
    end
  end
end
