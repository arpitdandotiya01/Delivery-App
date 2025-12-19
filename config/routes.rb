Rails.application.routes.draw do
  namespace :delivery do
    resources :orders, only: [ :index, :update ]
  end

  namespace :delivery do
    resources :orders, only: [ :index, :update ]
  end

  get "delivery/Orders"
  get "delivery/index"
  get "delivery/update"
  resources :orders, only: [ :new, :create, :index ]

  namespace :admin do
    resources :orders, only: [ :index, :edit, :update ]
    get "dashboard", to: "dashboard#index"
  end

  get "orders/new"
  get "orders/create"
  get "orders/index"
  get "home/index"
  get "users/new"
  get "users/create"
  root "home#index"

  get "/signup", to: "users#new"
  post "/signup", to: "users#create"

  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  get "up" => "rails/health#show", as: :rails_health_check

  namespace :admin do
    get "orders/index"
    get "orders/edit"
    get "orders/update"
    get "dashboard", to: "dashboard#index"
  end
end
