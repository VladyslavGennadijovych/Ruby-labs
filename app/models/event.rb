class Event < ApplicationRecord
  has_many :event_participants, dependent: :destroy
  has_many :participants, through: :event_participants

  has_many :locations, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  validates :date, presence: true
  validates :description, presence: true, length: { minimum: 10 }

  validates :name, uniqueness: { scope: :date, message: "з такою назвою вже існує на цю дату" }
end

