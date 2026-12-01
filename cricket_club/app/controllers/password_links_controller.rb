class PasswordLinksController < ApplicationController
  rate_limit to: 5, within: 10.minutes, only: :create,
             with: -> { redirect_to new_password_link_path, alert: "Too many attempts. Try again later." }

  def new; end

  def create
    user = User.find_by(email: params[:email].to_s)
    UserMailer.password_setup(user).deliver_now if user
    redirect_to signin_path, notice: "If that email is registered, a link has been sent."
  end
end
