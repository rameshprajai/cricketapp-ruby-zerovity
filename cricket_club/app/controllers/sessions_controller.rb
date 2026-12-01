class SessionsController < ApplicationController
  rate_limit to: 10, within: 3.minutes, only: :create,
             with: -> { redirect_to signin_path, alert: "Too many attempts. Try again later." }

  def new; end

  def create
    user = User.authenticate_by(email: params[:email].to_s, password: params[:password].to_s)
    if user&.activated?
      reset_session
      session[:user_id] = user.id
      redirect_to account_path, notice: "Signed in."
    else
      flash.now[:alert] = "Email or password is incorrect, or the account is not activated."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "Signed out.", status: :see_other
  end
end
