require "rails_helper"

RSpec.describe "Auth", type: :request do
  let!(:user) { create(:user, :admin, password: "password") }

  it "logs in successfully" do
    post "/auth/login", params: {
      email: user.email,
      password: "password"
    }

    expect(response).to have_http_status(:ok)
    expect(JSON.parse(response.body)).to have_key("token")
  end
end
