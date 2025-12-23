class CoursePolicy < ApplicationPolicy
  def create?
    user.school_admin?
  end
end
