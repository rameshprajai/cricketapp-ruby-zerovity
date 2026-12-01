class MembershipRequestsController < ApplicationController
  before_action :require_user

  def new
    @membership_request = current_user.membership_requests.new
  end

  def create
    permitted = params.require(:membership_request)
                      .permit(:junior_id, :involvement, :address_line, :town, :postcode, :reason)
    @membership_request = MembershipRequest.new(permitted)
    @membership_request.user = current_user
    if @membership_request.save
      redirect_to account_path, notice: "Request sent. An administrator will review it."
    else
      render :new, status: :unprocessable_entity
    end
  end
end
