require "rails_helper"


RSpec.describe "Api::V1::Enrollments", type: :request do
  let!(:student) { create(:user, :student) }
  let!(:course) { create(:course, school: student.school) }
  let!(:batch)  { create(:batch, course: course) }

  let(:token) { JsonWebToken.encode(user_id: student.id) }

  it "allows student to request enrollment" do
    post "/api/v1/enrollments",
         headers: { Authorization: "Bearer #{token}" },
         params: { batch_id: batch.id }

    expect(response).to have_http_status(:created)
  end
end
