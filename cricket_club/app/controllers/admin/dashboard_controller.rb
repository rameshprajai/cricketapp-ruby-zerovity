module Admin
  class DashboardController < BaseController
    def show
      @pending = MembershipRequest.pending.count
    end
  end
end
