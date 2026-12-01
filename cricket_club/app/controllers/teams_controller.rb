class TeamsController < ApplicationController
  def index
    @teams = Team.order(:name)
  end

  def show
    @team = Team.find(params[:id])
    @upcoming = @team.fixtures.upcoming
    @results = @team.fixtures.completed
  end
end
