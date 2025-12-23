class User < ApplicationRecord
  belongs_to :school, optional: true

  has_secure_password

  enum :role, { admin: 0, school_admin: 1, student: 2 }

  has_many :enrollments, foreign_key: :student_id
  has_many :batches, through: :enrollments
  has_many :progresses, foreign_key: :student_id

  validates :email, presence: true, uniqueness: true
  validates :school_id, presence: true, if: -> { school_admin? || student? }

end
