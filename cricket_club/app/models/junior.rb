class Junior < ApplicationRecord
  belongs_to :user
  has_many :membership_requests, dependent: :destroy

  attribute :consent, :boolean
  validates :consent, acceptance: { accept: true, allow_nil: false }, on: :create
  validates :first_name, :last_name, :date_of_birth, presence: true
  validate :must_be_a_child

  def full_name = "#{first_name} #{last_name}"

  private

  def must_be_a_child
    return if date_of_birth.blank?
    return if date_of_birth > User::ADULT_AGE.years.ago.to_date && date_of_birth <= Date.current

    errors.add(:date_of_birth, "must be for someone under #{User::ADULT_AGE}")
  end
end
