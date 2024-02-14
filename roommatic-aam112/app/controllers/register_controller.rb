class RegisterController < ApplicationController
    skip_before_action :authorize, only: [:new, :create]
    
    # GET /register/new
    def new
      @user = User.new
    end
  

    # POST /register
    def create
        user_params = params.require(:user).permit(:email, :password, :password_confirmation)
        email = user_params[:email]&.downcase
        @user = User.new(email: email, password: user_params[:password], password_confirmation: user_params[:password_confirmation])

        if @user.save
            session[:user_id] = @user.id
            redirect_to home_url, notice: 'Account created and logged in successfully.'
        else
            flash.now[:alert] = @user.errors.full_messages.join(", ")
            render :new, status: :unprocessable_entity
        end
    end

  
  
    private
  
    def user_params
      params.require(:user).permit(:email, :password, :password_confirmation)
    end
  end
  