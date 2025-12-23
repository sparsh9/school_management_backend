Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  post '/auth/login', to: 'auth#login'

  namespace :api do
    namespace :v1 do
      resources :schools, only: [:create, :update]
      resources :school_admins, only: [:create]

      resources :courses, only: [:create] do
        resources :batches, only: [:create]
      end

      resources :batches, only: [] do
        member do
          get :classmates
        end
      end

      resources :enrollments, only: [:create] do
        member do
          patch :approve
          patch :reject
        end
      end

      resources :progresses, only: [:update]
    end
  end



end
