class ApplicationController < ActionController::Base
  before_action :require_authentication

  helper_method :current_user, :logged_in?

  private

  # セッションからユーザーを取得
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # ログイン状態の判定
  def logged_in?
    current_user.present?
  end

  # 未認証時にAuth0ログインページへリダイレクト
  def require_authentication
    unless logged_in?
      redirect_to "/auth/auth0", allow_other_host: true
    end
  end
end
