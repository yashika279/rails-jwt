class UsersController < ApplicationController
  before_action :authenticate_request

  def profile
    render json: @current_user
  end
end