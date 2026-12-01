class Fixture < ApplicationRecord
  belongs_to :team
  enum :result, { won: 0, lost: 1, tied: 2, drawn: 3, abandoned: 4 }

  validates :opponent, :venue, :starts_at, presence: true

  scope :upcoming, -> { where(result: nil).where(starts_at: Time.current.beginning_of_day..).order(:starts_at) }
  scope :completed, -> { where.not(result: nil).order(starts_at: :desc) }
end
