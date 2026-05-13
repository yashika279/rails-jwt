class AuthController < ApplicationController
  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])

      token = JWT.encode(
        {
          user_id: user.id,
          exp: 24.hours.from_now.to_i
        },
        SECRET_KEY
      )

      render json: {
        token: token,
        message: "Login successful"
      }

    else
      render json: {
        error: "Invalid credentials"
      }, status: :unauthorized
    end
  end
end