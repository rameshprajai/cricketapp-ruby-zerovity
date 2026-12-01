class PagesController < ApplicationController
  def home
    @articles = NewsArticle.published.limit(3)
    @upcoming = Fixture.upcoming.includes(:team).limit(5)
    @results = Fixture.completed.includes(:team).limit(5)
  end

  def about; end
end
