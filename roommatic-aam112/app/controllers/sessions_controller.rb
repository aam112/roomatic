class SessionsController < ApplicationController
  skip_before_action :authorize
  
  def new
  end
  
  def create
    email = params[:email]&.downcase
    user = User.find_by(email: email)
  
    if user.present? && user.authenticate(params[:password])
      # Attempt to log in an existing user
      session[:user_id] = user.id
      redirect_to root_path, notice: 'Successfully logged in.'
    else
      # User doesn't exist or password is incorrect
      flash.now[:alert] = 'Email or password is incorrect'
      render :new, status: :unprocessable_entity
    end
  end
  
  def destroy
    session[:user_id] = nil
    redirect_to root_url, notice: "Logged out"
  end
end
