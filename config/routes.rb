Rails.application.routes.draw do

  devise_for :users
  root to: "teams#index"

  resources :teams
  resources :players
  resources :coaches
  resources :games
  resources :stat_lines
  resources :contracts
end
