module Jwt
  module Authenticator
    module_function

    def call(headers:)
      token = Jwt::Authenticator.authenticate_header(headers)
      raise Jwt::Errors::MissingTokenError if token.blank?

      decoded_token = Jwt::Decoder.decode(token:)
      user = Jwt::Authenticator.authenticate_user(decoded_token)

      raise Jwt::Errors::AuthenticationError unless user

      user
    end

    def authenticate_header(headers)
      headers["Authorization"]&.split("Bearer ")&.last
    end

    def authenticate_user(decoded_token)
      raise Jwt::Errors::InvalidTokenError unless decoded_token.is_a?(Hash) && decoded_token[:user_id]

      user = User.find(decoded_token[:user_id])
    end
  end
end
