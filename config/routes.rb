Rails.application.routes.draw do
  devise_for :admin, skip: [ :registrations ]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # Defines the root path route ("/")
  root to: "map#show"
  get "/map", to: "map#show"
  get "/countries/:iso/sidebar", to: "countries#sidebar"
  resources :countries, only: [ :index ], param: :iso do
    collection do
      get :map_data
      get :print_preview
    end
  end
  namespace :admin do
    resource :dashboard, only: :show
    resources :countries, only: [ :index, :show, :edit, :update ]
  end
  namespace :api do
    resources :countries, only: [ :index, :update ]
  end
end
