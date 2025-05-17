Rails.application.routes.draw do
  resources :events
  root "events#index" # якщо хочете, щоб головна сторінка була список подій
end
