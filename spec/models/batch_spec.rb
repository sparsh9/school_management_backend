require "rails_helper"

RSpec.describe Batch, type: :model do
  it "is valid with valid attributes" do
    expect(build(:batch)).to be_valid
  end
end
