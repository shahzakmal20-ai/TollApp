class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_permitted_parameters, only: [:create, :update]

  # Restrict profile photo upload only for operator users
  def update
    # resource = current_user (Devise helper)

    # If user is NOT operator, prevent profile_photo upload
    unless resource.operator?
      params[:user].delete(:profile_photo)
    end

    super
  end

  protected

  # Add strong parameters for Devise
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:profile_photo])
    devise_parameter_sanitizer.permit(:account_update, keys: [:profile_photo])
  end
end
