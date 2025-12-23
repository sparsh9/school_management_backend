module Api
  module V1
    class CoursesController < ApplicationController
      def create
        course = Course.new(course_params)
        authorize course

        course.school_id = current_user.school_id

        if course.save
          render json: course, status: :created
        else
          render json: course.errors, status: :unprocessable_entity
        end
      end

      private

      def course_params
        params.require(:course).permit(:name, :description)
      end
    end
  end
end
