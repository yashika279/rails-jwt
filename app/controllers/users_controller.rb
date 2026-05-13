class UsersController < ApplicationController
  before_action :authenticate_request, only: :profile

  def create

    user = User.new(user_params)

    if user.save

      puts "User created successfully"

      render json: {
        message: "User registered successfully",
        user: user
      }, status: :created

    else

      puts "User creation failed"

      render json: {
        errors: user.errors.full_messages
      }, status: :unprocessable_entity

    end
  end

  def profile
    render json: @current_user
  end

  private

  def user_params
    params.permit(
      :email,
      :password,
      :password_confirmation
    )
  end
end