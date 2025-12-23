class School < ApplicationRecord
  has_many :users
  has_many :courses

  validates :name, presence: true
end