class SessionsController < ApplicationController
  skip_before_action :require_authentication

  # Auth0コールバック処理
  def create
    auth_hash = request.env["omniauth.auth"]
    user = User.find_or_create_from_auth0(auth_hash)

    session[:user_id] = user.id
    redirect_to memos_path, notice: "ログインしました"
  end

  # ログアウト
  def destroy
    reset_session

    redirect_to auth0_logout_url, allow_other_host: true
  end

  # 認証失敗時
  def failure
    redirect_to root_path, alert: "認証に失敗しました: #{params[:message]}"
  end

  private

  # Auth0ログアウトURL
  def auth0_logout_url
    domain = ENV.fetch("AUTH0_DOMAIN")
    client_id = ENV.fetch("AUTH0_CLIENT_ID")
    return_to = "http://192.168.135.113:4006"

    "https://#{domain}/v2/logout?client_id=#{client_id}&returnTo=#{CGI.escape(return_to)}"
  end
end
