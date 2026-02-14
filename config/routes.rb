Rails.application.routes.draw do
  resources :people do
    collection do
      get 'admins'
    end
    member do
      get 'changed'
    end
  end
  resources :sessions, only: %i(new create destroy)

  get 'authentication' => 'sessions#new'
  post 'authentication' => 'sessions#create'
  delete 'logout' => 'sessions#destroy'

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
