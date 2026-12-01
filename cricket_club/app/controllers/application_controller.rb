class ApplicationController < ActionController::Base
  helper_method :current_user, :club

  private

  def club = Rails.configuration.x.club

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def require_user
    redirect_to signin_path, alert: "Please sign in first." unless current_user
  end
end
