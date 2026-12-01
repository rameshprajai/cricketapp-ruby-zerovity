class RegistrationsController < ApplicationController
  rate_limit to: 10, within: 10.minutes, only: :create,
             with: -> { redirect_to signup_path, alert: "Too many attempts. Try again later." }

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      UserMailer.password_setup(@user).deliver_now
      redirect_to signin_path, notice: "Account created. Check your email for the activation link."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  # :admin and :activated_at are deliberately not permitted.
  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :date_of_birth, :phone,
                                 :email_updates, :sms_updates)
  end
end
