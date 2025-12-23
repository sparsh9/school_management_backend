require "rails_helper"

RSpec.describe School, type: :model do
  it "is valid with valid attributes" do
    expect(build(:school)).to be_valid
  end
end
