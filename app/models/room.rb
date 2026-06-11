class Room < ApplicationRecord
  # ユーザーに属するという繋がり
  belongs_to :user

  has_many :reservations, dependent: :destroy

  # 仕様書の必須項目とバリデーション
  validates :title, presence: true
  validates :content, presence: true
  validates :address, presence: true

  # 料金は必須、かつ「1以上の整数」のみ許可（仕様書：料金が1円以上となるよう）
  validates :price, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1 }
end