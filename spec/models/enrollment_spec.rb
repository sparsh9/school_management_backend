require "rails_helper"

RSpec.describe Enrollment, type: :model do
  it "prevents duplicate enrollment" do
    enrollment = create(:enrollment)
    duplicate = build(:enrollment,
                      student: enrollment.student,
                      batch: enrollment.batch
    )

    expect(duplicate).not_to be_valid
  end
end
