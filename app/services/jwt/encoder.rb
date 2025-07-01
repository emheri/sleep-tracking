module Jwt
  module Encoder
    module_function

    SECRET_KEY = Rails.application.credentials.secret_key_base
    EXPIRATION_TIME = 1.day

    def encode(user:)
      exp = (Time.current + EXPIRATION_TIME).to_i
      payload = {
        user_id: user.id,
        exp: exp
      }

      access_token = JWT.encode(payload, SECRET_KEY, "HS256")
      [ access_token, exp ]
    end
  end
end
