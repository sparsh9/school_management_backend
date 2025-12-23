require "rails_helper"

RSpec.describe Progress, type: :model do
  it "is valid with valid attributes" do
    expect(build(:progress)).to be_valid
  end
end
