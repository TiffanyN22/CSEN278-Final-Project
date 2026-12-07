Rails.application.routes.draw do
  get "sessions/new"
  resources :comments
  resources :registrations do
    member do
      patch :cancel
    end
  end
  resources :events
  resources :categories
  resources :users, except: [:index]

  root "sessions#new" # make the log in page the default

  # Authentication routes
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"
  get    "/signup", to: "users#new"

  # Custom Routes
  get "/my_events", to: "users#my_events", as: :my_events

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
