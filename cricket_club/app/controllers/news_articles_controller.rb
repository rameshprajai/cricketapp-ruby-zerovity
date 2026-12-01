class NewsArticlesController < ApplicationController
  def index
    @articles = NewsArticle.published
  end

  def show
    @article = NewsArticle.published.find(params[:id])
  end
end
