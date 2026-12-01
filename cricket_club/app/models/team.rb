class Team < ApplicationRecord
  has_many :fixtures, dependent: :restrict_with_error
  validates :name, presence: true, uniqueness: true
end
