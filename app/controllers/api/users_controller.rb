class Api::UsersController < Api::ApplicationController
    before_action :authenticate_user!
    
    def index
        render json: {
            message: "welcome to home page"
        }, status: :ok
    end

    
end
