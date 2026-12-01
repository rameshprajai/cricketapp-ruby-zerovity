module Admin
  class MembershipRequestsController < BaseController
    def index
      @requests = MembershipRequest.includes(:user, :junior).order(:status, :created_at)
    end

    def update
      request_record = MembershipRequest.pending.find(params[:id])
      decision = params[:decision]
      return head(:bad_request) unless %w[approved rejected].include?(decision)

      request_record.update!(status: decision, reviewed_at: Time.current)
      redirect_to admin_membership_requests_path, notice: "Request #{decision}.", status: :see_other
    end
  end
end
