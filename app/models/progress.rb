class Progress < ApplicationRecord
  belongs_to :student, class_name: "User"
  belongs_to :batch

  validates :percentage_completed,
            numericality: { in: 0..100 }
end
