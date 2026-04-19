class Api::SessionsController < Api::ApplicationController
  skip_before_action :authenticate_user!
  
  def create
    user = User.find_by(email: user_params[:email].downcase)
    
    if user && user.valid_password?(user_params[:password])
      sign_in(user)
      render json: { success: true, user: user , message: "Log In successfully"}
    else
      render json: { success: false, error: 'Invalid email or password' }, status: :unauthorized
    end
  end

  def destroy
    sign_out(current_user)
    render json: { success: true, message: "logout successfully" }
  end

  def user_params
    params.require(:user).permit(:email, :password)
  end

end