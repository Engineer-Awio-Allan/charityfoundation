Rails.application.routes.draw do

  resources :partnership_inquiries do
  member do
    get :download
  end
end
  root "page#index"
  get "page/about"
  get "page/services"
  get "page/women"
  get "page/children"
  get "page/getinvolve"
  get "page/donate"
  get "page/stories"
  get "page/parteners"
  get "page/blogs"
  get "page/contact"
   resources :inquiries, only: [:new, :create]
 
end
