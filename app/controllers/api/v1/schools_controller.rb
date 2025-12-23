module Api
  module V1
    class SchoolsController < ApplicationController
      def create
        school = School.new(school_params)
        authorize school

        if school.save
          render json: school, status: :created
        else
          render json: school.errors, status: :unprocessable_entity
        end
      end

      def update
        school = School.find(params[:id])
        authorize school

        if school.update(school_params)
          render json: school
        else
          render json: school.errors, status: :unprocessable_entity
        end
      end

      private

      def school_params
        params.require(:school).permit(:name, :address, :description)
      end
    end
  end
end
