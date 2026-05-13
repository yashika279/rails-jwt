class ApplicationController < ActionController::API

  SECRET_KEY = Rails.application.secret_key_base

  def authenticate_request

    header = request.headers['Authorization']

    token = header.split(' ').last if header

    begin
      decoded = JWT.decode(token, SECRET_KEY)[0]

      @current_user = User.find(decoded["user_id"])

    rescue JWT::DecodeError
      render json: {
        error: "Invalid token"
      }, status: :unauthorized
    end
  end
end
