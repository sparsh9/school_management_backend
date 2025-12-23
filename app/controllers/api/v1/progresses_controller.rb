module Api
  module V1
    class ProgressesController < ApplicationController
      def update
        progress = Progress.find_or_initialize_by(
          student_id: params[:student_id],
          batch_id: params[:batch_id]
        )

        authorize progress

        progress.update!(
          percentage_completed: params[:percentage_completed]
        )

        render json: progress
      end
    end
  end
end
