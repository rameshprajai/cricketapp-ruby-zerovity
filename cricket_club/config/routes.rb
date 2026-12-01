Rails.application.routes.draw do
  root "pages#home"
  get "about", to: "pages#about"

  resources :teams, only: %i[index show]
  resources :news, only: %i[index show], controller: "news_articles"
  get "fixtures", to: "fixtures#index"
  get "results", to: "fixtures#results"

  get  "signup", to: "registrations#new"
  post "signup", to: "registrations#create"

  get    "signin",  to: "sessions#new"
  post   "signin",  to: "sessions#create"
  delete "signout", to: "sessions#destroy"

  resources :password_links, only: %i[new create]
  get   "password/:token", to: "passwords#edit", as: :password_setup
  patch "password/:token", to: "passwords#update"

  resource :account, only: %i[show edit update]
  resources :juniors, only: %i[new create destroy]
  resources :membership_requests, only: %i[new create]

  namespace :admin do
    root "dashboard#show"
    resources :teams, except: :show
    resources :fixtures, except: :show
    resources :news_articles, except: :show
    resources :membership_requests, only: %i[index update]
  end
end
