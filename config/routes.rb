Rails.application.routes.draw do
  root "memos#index"

  resources :memos, only: [:index, :new, :create, :edit, :update, :destroy] do
    collection do
      get :by_date
    end
  end
end