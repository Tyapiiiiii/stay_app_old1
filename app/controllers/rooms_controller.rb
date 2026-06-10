class RoomsController < ApplicationController
  # ログインしていないと施設登録できないように制御
  before_action :current_user, only: [:new, :create]

  def index
    @rooms = Room.all
  end

  def new
    @room = current_user.rooms.build
  end

  def create
    @room = current_user.rooms.build(room_params)
    if @room.save
      flash[:notice] = "施設を登録しました"
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @room = Room.find(params[:id])
  end

  private

  def room_params
    # 仕様書：施設名、施設詳細、料金、住所を必須項目
    params.require(:room).permit(:title, :content, :address, :price)
  end
end
