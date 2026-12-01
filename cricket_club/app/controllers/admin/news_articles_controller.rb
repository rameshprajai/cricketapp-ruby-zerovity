module Admin
  class NewsArticlesController < BaseController
    before_action :set_record, only: %i[edit update destroy]

    def index
      @records = NewsArticle.order(created_at: :desc)
    end

    def new
      @record = NewsArticle.new
    end

    def create
      @record = NewsArticle.new(record_params)
      save_and_respond(:new)
    end

    def edit; end

    def update
      @record.assign_attributes(record_params)
      save_and_respond(:edit)
    end

    def destroy
      if @record.destroy
        redirect_to admin_news_articles_path, notice: "Deleted.", status: :see_other
      else
        redirect_to admin_news_articles_path, alert: @record.errors.full_messages.to_sentence, status: :see_other
      end
    end

    private

    def set_record
      @record = NewsArticle.find(params[:id])
    end

    def record_params
      params.require(:news_article).permit(:title, :body, :published_at)
    end

    def save_and_respond(template)
      if @record.save
        redirect_to admin_news_articles_path, notice: "Saved."
      else
        render template, status: :unprocessable_entity
      end
    end
  end
end
