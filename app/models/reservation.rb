class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  # 1. 必須チェック
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :person_count, presence: true
  
  # 4. 人数は1人以上
  validates :person_count, numericality: { only_integer: true, greater_than_or_equal_to: 1 }

  # 2 & 3. 日付のカスタムバリデーション
  validates :start_date_must_be_after_today
  validates :end_date_must_be_after_start_date

  private

  # チェックイン日が今日以降かチェック
  def start_date_must_be_after_today
    if start_date.present? && start_date < Date.today
      errors.add(:start_date, "は本日以降の日付を選択してください")
    end
  end

  # チェックアウト日がチェックイン日以降かチェック
  def end_date_must_be_after_start_date
    if end_date.present? && end_date.present? && end_date <= start_date
      errors.add(:end_date, "はチェックイン日より後の日付を選択してください")
    end
  end
end
