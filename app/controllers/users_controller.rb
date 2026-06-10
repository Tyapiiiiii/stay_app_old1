class UsersController < ApplicationController
  def new
    @user = User.new
  end
  def create
    @user = User.new(user_params)
    if @user.save
      session[:user_id] = @user.id # 登録と同時にログイン状態にする
      flash[:notice] = "ユーザー登録が完了しました"
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  private

  # 仕様書の必須項目（名前、メール、パスワード、確認用パスワード）を許可
  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end
