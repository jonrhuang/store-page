Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  root "products#index"
  resources :products do
    post :add_to_cart, on: :member
    resources :subscribers, only: [ :create ]
  end
  resource :unsubscribe, only: [ :show ]
  resource :cart, only: [ :show ] do
    delete "", to: "carts#clear", as: :clear
    patch "items/:product_id", to: "carts#update_item", as: :item
    delete "items/:product_id", to: "carts#remove_item"
  end
end
