class SesionesController < ApplicationController
  def new
  end

  def create
    usuario = Usuario.find_by(email: params[:email])
    if usuario&.authenticate(params[:password])
      session[:usuario_id] = usuario.id
      redirect_to root_path, notice: 'Bienvenido'
    else
      flash.now[:alert] = 'Correo o contraseña incorrectos'
      render :new
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: 'Sesión cerrada'
  end
end
