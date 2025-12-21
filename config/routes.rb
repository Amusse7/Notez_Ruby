Rails.application.routes.draw do
  get "activity/index"
  get "clients/index"
  get "clients/show"
  get "clients/new"
  get "clients/edit"
  devise_for :users

  root "home#index"

  resources :clients do
    resources :notes, only: [ :create, :edit, :update, :destroy ]
  end

  get "activity", to: "activity#index"
end
