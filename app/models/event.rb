class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :attendances
  has_many :attendees, through: :attendances, source: :user, class_name: "User"

  scope :past, -> { where(date: ..Date.today - 1.days) }
  scope :upcoming, -> { where(date: Date.today..) }
end
