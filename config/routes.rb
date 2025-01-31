Rails.application.routes.draw do
  resources :providers do
    resource :api_sample, only: %i[show], shallow: true
    resource :api_test_data, only: %i[show new create destroy], shallow: true
    resource :sync_applications, only: %i[create], shallow: true

    resources :dfe_applications, only: %i[index show] do
      resources :changes, only: %i[index], module: :dfe_applications
      resources :interviews, only: [ :index, :new, :create, :edit, :update ], module: :dfe_applications do
        resource :cancel, only: [ :new, :create ], module: :interviews
      end
      resources :notes, only: [ :index, :new, :create ], module: :dfe_applications
    end
  end

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  root "providers#index"
end
