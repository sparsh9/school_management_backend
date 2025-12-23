class BatchPolicy < ApplicationPolicy
  def create?
    user.school_admin?
  end
  def classmates?
    user.student?
  end
end
