module Api
  module V1
    class EnrollmentsController < ApplicationController
      def create
        batch = Batch.find(params[:batch_id])

        enrollment = Enrollment.new(
          student: current_user,
          batch: batch,
          status: :pending
        )

        authorize enrollment

        unless batch.course.school_id == current_user.school_id
          return render json: { error: "Unauthorized" }, status: :forbidden
        end

        if enrollment.save
          render json: enrollment, status: :created
        else
          render json: enrollment.errors, status: :unprocessable_entity
        end
      end

      def approve
        enrollment = Enrollment.find(params[:id])
        authorize enrollment, :approve?

        enrollment.update!(status: :approved)
        render json: enrollment
      end

      def reject
        enrollment = Enrollment.find(params[:id])
        authorize enrollment, :reject?

        enrollment.update!(status: :rejected)
        render json: enrollment
      end
    end
  end
end
