Rails.application.routes.draw do
  # Página principal después del login
  root "dashboard#index"

  # Vista directa del dashboard (opcional si ya usas root)
  get "dashboard/index"

  # Registro de usuarios
  resources :usuarios, only: [:new, :create]

  # Login (solo new y create)
  resources :sesiones, only: [:new, :create]

  # Ruta personalizada para logout
  delete "logout", to: "sesiones#destroy", as: :logout

  # Alias opcionales para login
  get "login", to: "sesiones#new", as: :login
  post "login", to: "sesiones#create"
end
