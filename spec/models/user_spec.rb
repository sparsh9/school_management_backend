require "rails_helper"

RSpec.describe User, type: :model do
  it "allows admin without school" do
    user = build(:user, :admin)
    expect(user).to be_valid
  end

  it "requires school for student" do
    user = build(:user, role: :student, school: nil)
    expect(user).not_to be_valid
  end
end
