Rails.application.routes.draw do
    require 'sidekiq/web'
    
  # Default scope is `/users/...`. Avoid `path: ''` — it breaks POST `/signup` (registration create stays POST `/users`).
  devise_for :users, path_names: {
    sign_in: 'login',
    sign_out: 'logout',
    sign_up: 'signup'
  },
  controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"


  # namespace :api, defaults: {format: :json} do
  #   post 'login', to: 'session#create'
  #   delete 'logout', to: 'session#destroy'
  #   resources :users, only: [:index, :show]
  # end
  
  namespace :api, defaults: { format: :json } do
    resources :users, only: [:index, :show]
  end

  mount Sidekiq::Web => '/sidekiq'

end
