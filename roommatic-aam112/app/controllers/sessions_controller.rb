class SessionsController < ApplicationController
  skip_before_action :authorize
  
  def new
  end
  
  def create
    email = params[:email]&.downcase
    user = User.find_by(email: email)
  
    if user.present?
      # Attempt to log in an existing user
      if user.authenticate(params[:password])
        session[:user_id] = user.id
        redirect_to root_path, notice: 'Successfully logged in.'
      else
        flash.now[:alert] = 'Email or password is incorrect'
        render :new, status: :unprocessable_entity
      end
    else
      # Attempt to create a new user
      user = User.new(email: email, password: params[:password], password_confirmation: params[:password])
      if user.save
        session[:user_id] = user.id
        redirect_to root_path, notice: 'Account created and logged in successfully.'
      else
        flash.now[:alert] = user.errors.full_messages.join(", ")
        render :new, status: :unprocessable_entity
      end
    end
  end
  
  

  def destroy
    session[:user_id] = nil
    redirect_to root_url, notice: "Logged out"
  end
end
