require "rails_helper"

RSpec.describe "Api::V1::Courses", type: :request do
  let!(:school_admin) { create(:user, :school_admin) }
  let(:token) { JsonWebToken.encode(user_id: school_admin.id) }

  it "allows school admin to create course" do
    post "/api/v1/courses",
         headers: { Authorization: "Bearer #{token}" },
         params: {
           course: {
             name: "Maths",
             description: "Math course"
           }
         }

    expect(response).to have_http_status(:created)
  end
end
