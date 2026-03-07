Rails.application.routes.draw do
  root "registros_diarios#index"

  resources :registros_diarios
  resources :registros_cartoes

  get "quinzena", to: "quinzena#index", as: "quinzena"
end