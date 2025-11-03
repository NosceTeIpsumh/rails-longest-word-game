Rails.application.routes.draw do

  get "up" => "rails/health#show", as: :rails_health_check
  post 'score', to: 'games#score'

  root 'games#new'
end
