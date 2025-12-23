module Api
  module V1
    class BatchesController < ApplicationController
      def create
        course = Course.find(params[:course_id])
        batch = course.batches.new(batch_params)

        authorize batch

        unless course.school_id == current_user.school_id
          return render json: { error: "Unauthorized" }, status: :forbidden
        end

        if batch.save
          render json: batch, status: :created
        else
          render json: batch.errors, status: :unprocessable_entity
        end
      end

      def classmates
        batch = Batch.find(params[:id])
        authorize batch, :classmates?

        enrollment = Enrollment.find_by(
          batch: batch,
          student: current_user,
          status: :approved
        )

        return render json: { error: "Unauthorized" }, status: :forbidden unless enrollment

        classmates = batch.students.includes(:progresses).map do |student|
          {
            id: student.id,
            name: student.name,
            progress: student.progresses.find_by(batch: batch)&.percentage_completed || 0
          }
        end

        render json: classmates
      end

      private

      def batch_params
        params.require(:batch).permit(:name, :start_date, :end_date)
      end
    end
  end
end
