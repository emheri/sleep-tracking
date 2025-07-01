class ApplicationController < ActionController::API
  before_action :authorize_request

  attr_reader :current_user

  private

  def authorize_request
    @current_user = Jwt::Authenticator.call(headers: request.headers)
  rescue Jwt::Errors::AuthenticationError, Jwt::Errors::ExpiredTokenError, Jwt::Errors::InvalidTokenError, Jwt::Errors::MissingTokenError => e
    render json: { error: e.message }, status: :unauthorized
  end
end
