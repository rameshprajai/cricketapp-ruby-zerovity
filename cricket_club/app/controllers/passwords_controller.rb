class PasswordsController < ApplicationController
  before_action :load_user

  def edit; end

  def update
    attrs = params.require(:user).permit(:password, :password_confirmation)
    if attrs[:password].blank?
      @user.errors.add(:password, "can't be blank")
    elsif @user.update(password: attrs[:password], password_confirmation: attrs[:password_confirmation].to_s,
                       activated_at: @user.activated_at || Time.current)
      reset_session
      return redirect_to signin_path, notice: "Password saved. You can now sign in."
    end
    render :edit, status: :unprocessable_entity
  end

  private

  def load_user
    @user = User.find_by_token_for(:password_setup, params[:token])
    redirect_to new_password_link_path, alert: "That link is invalid or has expired." unless @user
  end
end
