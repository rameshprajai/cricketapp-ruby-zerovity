class AccountsController < ApplicationController
  before_action :require_user

  def show
    @juniors = current_user.juniors.order(:first_name)
    @requests = current_user.membership_requests.includes(:junior).order(created_at: :desc)
  end

  def edit
    @user = User.find(current_user.id)
  end

  def update
    @user = User.find(current_user.id)
    if @user.update(params.require(:user).permit(:first_name, :last_name, :phone, :email_updates, :sms_updates))
      redirect_to account_path, notice: "Details updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end
end
