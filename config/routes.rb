Rails.application.routes.draw do
  # Auth0認証
  get "/auth/auth0/callback", to: "sessions#create"
  get "/auth/failure", to: "sessions#failure"
  delete "/logout", to: "sessions#destroy", as: :logout

  # メモ
  resources :memos, only: [:index, :new, :create, :edit, :update] do
    collection do
      get :completed
    end
  end

  # ルート
  root "memos#index"

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end
