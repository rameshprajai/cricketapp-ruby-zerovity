class User < ApplicationRecord
  ADULT_AGE = 18

  # No password at sign-up: it is set from the emailed activation link.
  has_secure_password validations: false

  has_many :juniors, dependent: :destroy
  has_many :membership_requests, dependent: :destroy

  normalizes :email, with: ->(e) { e.strip.downcase }

  generates_token_for :password_setup, expires_in: 2.days do
    [password_digest&.last(10), activated_at&.to_i]
  end

  validates :first_name, :last_name, presence: true, length: { maximum: 60 }
  validates :email, presence: true, uniqueness: true, length: { maximum: 254 },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :date_of_birth, presence: true
  validates :phone, length: { maximum: 20 }, format: { with: /\A\+?[\d\s\-()]{7,}\z/ }, allow_blank: true
  validates :password, length: { minimum: 10, maximum: 72 }, confirmation: true, allow_nil: true
  validate :must_be_adult

  def full_name = "#{first_name} #{last_name}"
  def activated? = activated_at.present?

  private

  def must_be_adult
    return if date_of_birth.blank? || date_of_birth <= ADULT_AGE.years.ago.to_date

    errors.add(:date_of_birth, "shows you are under #{ADULT_AGE}. A parent or carer must sign up and add you.")
  end
end
