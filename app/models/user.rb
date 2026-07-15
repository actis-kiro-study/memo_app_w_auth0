class User < ApplicationRecord
  has_many :memos, dependent: :destroy

  validates :provider, presence: true
  validates :uid, presence: true, uniqueness: { scope: :provider }

  # Auth0コールバック情報からユーザーを検索または作成
  def self.find_or_create_from_auth0(auth_hash)
    find_or_create_by(provider: auth_hash["provider"], uid: auth_hash["uid"]) do |user|
      user.given_name = auth_hash.dig("info", "given_name")
      user.family_name = auth_hash.dig("info", "family_name")
      user.email = auth_hash.dig("info", "email")
    end
  end

  # 表示名を返す（姓 + 名）
  def display_name
    [family_name, given_name].compact.join(" ").presence || email || uid
  end
end
