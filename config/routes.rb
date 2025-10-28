Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  get "/hello_path" => "example_pages#hello_method"
  # type of request - path - controller - method

  get "/fortune_path" => "example_pages#fortune_action"
  # get "/fortune_path", controller: "my_examples", action: "fortune_action"


  get "/lotto_path" => "example_pages#lotto_action"
  # get "/lotto_path", controller: "my_examples", action: "lotto_action"
  get "/counter_path" => "example_pages#counter_action"
  # get "/counter_path", controller: "my_examples", action: "counter_action"
end
