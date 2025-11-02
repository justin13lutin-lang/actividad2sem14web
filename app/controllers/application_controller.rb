class ApplicationController < ActionController::Base
  helper_method :current_user

  def current_user
    @current_user ||= Usuario.find_by(id: session[:usuario_id])
  end

  def require_login
    redirect_to new_sesion_path, alert: 'Inicia sesión' unless current_user
  end
end
