Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      post "login", to: "authentication#login"
      post "register", to: "users#create"
      get "profile", to: "users#show"

      resources :sleep_times, only: [ :index ] do
        collection do
          post "clock_in", to: "sleep_times#clock_in"
          patch "clock_out", to: "sleep_times#clock_out"
        end
      end

      post "follow/:id", to: "follows#follow_user"
      delete "unfollow/:id", to: "follows#unfollow_user"
      get "follow/feed", to: "follows#feed"
    end
  end
end
