class AuthController < ApplicationController

  SECRET_KEY = Rails.application.secret_key_base

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])

      access_token = generate_access_token(user)

      refresh_token = SecureRandom.hex(64)

      user.update(
        refresh_token: refresh_token
      )

      puts "Access and refresh token generated"

      render json: {
        access_token: access_token,
        refresh_token: refresh_token
      }

    else

      render json: {
        error: "Invalid credentials"
      }, status: :unauthorized

    end
  end

  def refresh

    refresh_token = params[:refresh_token]
  
    user = User.find_by(
      refresh_token: refresh_token
    )
  
    if user
  
      access_token = generate_access_token(user)
  
      puts "New access token generated"
  
      render json: {
        access_token: access_token
      }
  
    else
  
      render json: {
        error: "Invalid refresh token"
      }, status: :unauthorized
  
    end
  end

  def logout

    @current_user.update(
      refresh_token: nil
    )
  
    render json: {
      message: "Logged out successfully"
    }
  end

  private

  def generate_access_token(user)

    JWT.encode(
      {
        user_id: user.id,
        exp: 15.minutes.from_now.to_i
      },
      SECRET_KEY
    )

  end
end