# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  respond_to :json
  skip_before_action :verify_authenticity_token
  # before_action :configure_sign_in_params, only: [:create]
  # GET /resource/sign_in
  # def new
  #   super
  # end

  # POST /resource/sign_in
  def create
    self.resource = warden.authenticate!(auth_options)
    sign_in(resource_name, resource)

    token, _payload = Warden::JWTAuth::UserEncoder.new.call(resource, resource_name, nil)

    render json: {
      message: "login successfully",
      token: token,
      user: {
        id: resource.id,
        email: resource.email
      }
    }, status: :ok
  end


  # DELETE /resource/sign_out
  def destroy
    sign_out(resource_name)
    render json: {
      message: "Logout successfully"
    }, status: :ok
  end

  # protected

  # If you have extra params to permit, append them to the sanitizer.
  # def configure_sign_in_params
  #   devise_parameter_sanitizer.permit(:sign_in, keys: [:attribute])
  # end
end
