Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # CRUD Routes
  # # See all pets
  # get "pets", to: "pets#index"

  # # form
  # get "pets/new", to: "pets#new", as: :new_pet

  # # create the instance
  # post "pets", to: "pets#create"

  # # See one pet
  # get "pets/:id", to: "pets#show", as: :pet

  # # Return a pet
  # delete "pets/:id", to: "pets#destroy"

  resources :pets, only: [:index, :show, :new, :create, :destroy] # rubocop:disable Layout/SpaceInsideArrayLiteralBrackets
end
