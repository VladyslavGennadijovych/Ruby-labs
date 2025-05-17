class Participant < ApplicationRecord
  has_many :event_participants, dependent: :destroy
  has_many :events, through: :event_participants

  validates :name, presence: true
end
