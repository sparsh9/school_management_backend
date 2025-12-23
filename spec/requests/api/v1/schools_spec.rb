require "rails_helper"

RSpec.describe "Api::V1::Schools", type: :request do
  let!(:admin) { create(:user, :admin) }
  let(:token) { JsonWebToken.encode(user_id: admin.id) }

  it "allows admin to create school" do
    post "/api/v1/schools",
         headers: { Authorization: "Bearer #{token}" },
         params: {
           school: {
             name: "Test School",
             address: "NYC",
             description: "Demo"
           }
         }

    expect(response).to have_http_status(:created)
  end
end
