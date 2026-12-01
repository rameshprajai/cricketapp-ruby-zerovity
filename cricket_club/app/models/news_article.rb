class NewsArticle < ApplicationRecord
  validates :title, :body, presence: true
  scope :published, -> { where(published_at: ..Time.current).order(published_at: :desc) }
end
