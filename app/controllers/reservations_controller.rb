class ReservationsController < ApplicationController
    before_action :current_userが空なら、session情報をもとにデータベースからユーザーを探して代入する

    # 確認画面を表示するアクション
    def confirm
      @room = Room.find(params[:room_id])
      @reservation = current_user.reservations.build(reservation_params)
      @reservation.room = @room

      if @reservation.valid?
        # 仕様書：宿泊日数を計算（チェックアウト - チェックイン）
        @days = (@reservation.end_date - @reservation.start_date).to_i
        # 仕様書：合計料金の計算（宿泊数 × 人数 × 日額料金）
        @total_price = @days * @reservation.person_count * @room.price
      else
       # バリデーションエラー（過去の日付など）があれば詳細画面に戻す
       render "rooms/show", status: :unprocessable_entity
      end
    end

    # ② 確定ボタンを押したときにデータベースに保存するアクション
    def create
      @room = Room.find(params[:room_id])
      @reservation = current_user.reservations.build(reservation_params)
      @reservation.room = @room

      if @reservation.save
        flash[:notice] = "予約が完了しました"
        redirect_to reservations_path
      else
        render "rooms/show", status: :unprocessable_entity
      end
    end

    # ③ 予約済み一覧画面
    def index
      @reservations = current_user.reservations.includes(:room)
    end

    private

    def reservation_params
      params.require(:reservation).permit(:start_date, :end_date, :person_count)
    end
end
