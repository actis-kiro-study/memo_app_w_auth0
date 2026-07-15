class Memo < ApplicationRecord
  belongs_to :user

  enum :status, { active: 0, completed: 1 }

  validates :content, presence: true
  validates :status, presence: true

  scope :for_user, ->(user) { where(user: user) }

  # 期限超過かどうかを判定
  # 期限が設定されており、未完了で、期限日が今日より前の場合にtrue
  def overdue?
    due_date.present? && active? && due_date < Date.today
  end

  # メモ内容の先頭50文字を返す
  def truncated_content
    content.truncate(50)
  end

  # 完了に変更
  def mark_as_completed!
    update!(status: :completed)
  end

  # 継続に変更
  def mark_as_active!
    update!(status: :active)
  end
end
