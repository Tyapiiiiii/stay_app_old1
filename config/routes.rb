Rails.application.routes.draw do
  get "rooms/index"
 # トップページ（施設一覧・検索）へのルーティング
 root 'rooms#index'

 # ユーザー関連のルーティング
 resources :users, only: [:new, :create, :show] do
  member do
    get 'edit_account'
    patch 'update_account'
    get 'edit_profile'
    patch 'update_profile'
   end
 end
end