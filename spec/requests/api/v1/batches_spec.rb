require "rails_helper"

RSpec.describe "Api::V1::Batches", type: :request do
  describe "POST /api/v1/courses/:course_id/batches" do
    let!(:school) { create(:school) }
    let!(:school_admin) { create(:user, :school_admin, school: school) }
    let!(:course) { create(:course, school: school) }

    let(:token) { JsonWebToken.encode(user_id: school_admin.id) }

    let(:valid_params) do
      {
        batch: {
          name: "Batch A",
          start_date: Date.today,
          end_date: Date.today + 3.months
        }
      }
    end

    it "allows school admin to create batch for their school" do
      post "/api/v1/courses/#{course.id}/batches",
           headers: { Authorization: "Bearer #{token}" },
           params: valid_params

      expect(response).to have_http_status(:created)
      expect(JSON.parse(response.body)["name"]).to eq("Batch A")
    end

    it "prevents school admin from creating batch for another school" do
      other_school = create(:school)
      other_course = create(:course, school: other_school)

      post "/api/v1/courses/#{other_course.id}/batches",
           headers: { Authorization: "Bearer #{token}" },
           params: valid_params

      expect(response).to have_http_status(:forbidden)
    end
  end

  describe "GET /api/v1/batches/:id/classmates" do
    let!(:school) { create(:school) }
    let!(:student) { create(:user, :student, school: school) }
    let!(:other_student) { create(:user, :student, school: school) }

    let!(:course) { create(:course, school: school) }
    let!(:batch) { create(:batch, course: course) }

    let!(:approved_enrollment) do
      create(:enrollment,
             student: student,
             batch: batch,
             status: :approved
      )
    end

    let!(:classmate_enrollment) do
      create(:enrollment,
             student: other_student,
             batch: batch,
             status: :approved
      )
    end

    let(:token) { JsonWebToken.encode(user_id: student.id) }

    it "returns classmates for an approved student" do
      get "/api/v1/batches/#{batch.id}/classmates",
          headers: { Authorization: "Bearer #{token}" }

      expect(response).to have_http_status(:ok)

      body = JSON.parse(response.body)
      expect(body.size).to eq(2)

      names = body.map { |s| s["name"] }
      expect(names).to include(student.name, other_student.name)
    end

    it "prevents access if student is not approved" do
      Enrollment.where(student: student, batch: batch).delete_all

      get "/api/v1/batches/#{batch.id}/classmates",
          headers: { Authorization: "Bearer #{token}" }

      expect(response).to have_http_status(:forbidden)
    end
  end
end
