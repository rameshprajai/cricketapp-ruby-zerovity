class MembershipRequest < ApplicationRecord
  INVOLVEMENTS = ["Player", "Parent or carer", "Umpire", "Scorer", "Volunteer", "Committee member", "Supporter"].freeze

  belongs_to :user
  belongs_to :junior, optional: true

  enum :status, { pending: 0, approved: 1, rejected: 2 }, default: :pending

  validates :involvement, inclusion: { in: INVOLVEMENTS }
  validates :address_line, :town, :postcode, :reason, presence: true
  validates :reason, length: { maximum: 1000 }
  validate :junior_belongs_to_user
  validate :no_duplicate_pending, on: :create

  def applicant_name = junior ? "#{junior.full_name} (junior)" : user.full_name

  private

  def junior_belongs_to_user
    errors.add(:junior, "is not on your account") if junior_id && junior&.user_id != user_id
  end

  def no_duplicate_pending
    return unless MembershipRequest.pending.exists?(user_id: user_id, junior_id: junior_id, involvement: involvement)

    errors.add(:base, "You already have a pending request for this role")
  end
end
