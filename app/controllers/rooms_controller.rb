class RoomsController < ApplicationController
  # ログインしていないと施設登録できないように制御
  before_action :current_user, only: [:new, :create]

  def index
    @rooms = Room.all
    # 【エリア検索】パラメータに area があれば、住所(address)からあいまい検索
    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end
    # 【キーワード検索】パラメータに keyword があれば、施設名(title)か紹介文(content)からあいまい検索
    if params[:keyword].present?
      @rooms = @rooms.where("title LIKE ? OR content LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
    end
    # 仕様書：検索結果ページには施設の合計件数を表示する
    @rooms_count = @rooms.count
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
    @reservation ||= Reservation.new
  end

  private

  def room_params
    # 仕様書：施設名、施設詳細、料金、住所を必須項目
    params.require(:room).permit(:title, :content, :address, :price)
  end
end
