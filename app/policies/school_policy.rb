class SchoolPolicy < ApplicationPolicy
  def create?
    user.admin?
  end

  def update?
    user.admin? || user.school_admin?
  end
end
