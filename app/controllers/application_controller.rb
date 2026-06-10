class ApplicationController < ActionController::Base
  # ビュー（HTMLファイル）側でもこのメソッドを使えるようにする1行
  helper_method :current_user, :logged_in?

  private

  # 現在ログインしているユーザーを返す（いなければnil）
  def current_user
    # @current_userが空なら、session情報をもとにデータベースからユーザーを探して代入する
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # ログインしているかどうかを真偽値（true/false）で返す
  def logged_in?
    current_user.present?
  end
end
