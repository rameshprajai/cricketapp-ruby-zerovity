class JuniorsController < ApplicationController
  before_action :require_user

  def new
    @junior = Junior.new
  end

  def create
    @junior = current_user.juniors.new(params.require(:junior).permit(:first_name, :last_name, :date_of_birth, :consent))
    if @junior.save
      redirect_to account_path, notice: "Junior added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    current_user.juniors.find(params[:id]).destroy
    redirect_to account_path, notice: "Junior removed.", status: :see_other
  end
end
