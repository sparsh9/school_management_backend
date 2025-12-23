class ProgressPolicy < ApplicationPolicy
  def update?
    user.school_admin?
  end
end