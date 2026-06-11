Rails.application.routes.draw do
  get "sessions/new"
  get "rooms/index"
 # トップページ（施設一覧・検索）へのルーティング
 root 'rooms#index'

 # 施設関連のルーティングを追加（一覧、新規、作成、詳細）
 resources :rooms, only: [:index, :new, :create, :show] do
  resources :reservations, only: [:create] do
    collection do
      post 'confirm'
    end
  end
 end

 # 💡 予約完了画面や、のちの「予約済み一覧」のために単体でも定義しておきます
 resources :reservations, only: [:index]

 # ログイン・ログアウト用のルーティング
 get 'login', to: 'sessions#new'
 post 'login', to: 'sessions#create'
 delete 'logout', to: 'sessions#destroy'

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