class ApplicationController < ActionController::API
  before_action :authorize_request
  include Pundit::Authorization

  attr_reader :current_user

  private

  def authorize_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header

    decoded = JsonWebToken.decode(token)
    @current_user = User.find(decoded[:user_id]) if decoded
  rescue ActiveRecord::RecordNotFound, NoMethodError
    render json: { errors: 'Unauthorized' }, status: :unauthorized
  end
end
