class SessionsController < ApplicationController
  def new
  end

  def create
    # 入力されたメールアドレスでユーザーを検索
    user = User.find_by(email: params[:session][:email].downcase)

    # ユーザーが存在し、かつパスワードが正しいかチェック（has_secure_passwordの機能）
    if user&.authenticate(params[:session][:password])
      session[:user_id] = user.id # セッションにIDを保存
      flash[:notice] = "ログインしました"
      redirect_to root_path
    else
      # 失敗した場合はエラーメッセージを出してログイン画面を再表示
      flash.now[:alert] = "メールアドレスまたはパスワードが正しくありません"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session.delete(:user_id) # セッションを消す
    flash[:notice] = "ログアウトしました"
    redirect_to root_path, status: :see_other
  end
end