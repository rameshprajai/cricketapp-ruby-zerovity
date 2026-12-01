class FixturesController < ApplicationController
  def index
    @fixtures = Fixture.upcoming.includes(:team)
  end

  def results
    @fixtures = Fixture.completed.includes(:team)
  end
end
