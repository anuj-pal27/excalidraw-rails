# frozen_string_literal: true

class ApplicationController < ActionController::Base
    before_action :authenticate_request, unless: :devise_controller?

    def authenticate_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header

    begin
        decoded = JwtService.decode(token)
        @current_user = User.find(decoded["user_id"])
    rescue
        render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end
end
