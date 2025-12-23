module Api
  module V1
    class SchoolAdminsController < ApplicationController
      def create
        authorize User

        admin = User.new(school_admin_params)
        admin.role = :school_admin

        if admin.save
          render json: admin, status: :created
        else
          render json: admin.errors, status: :unprocessable_entity
        end
      end

      private

      def school_admin_params
        params.require(:user).permit(:name, :email, :password, :school_id)
      end
    end
  end
end
