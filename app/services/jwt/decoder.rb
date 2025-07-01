module Jwt
  module Decoder
    module_function

    def decode(token:)
      decoded = JWT.decode(token, Jwt::Encoder::SECRET_KEY, true, { algorithm: "HS256" })[0]

      decoded.symbolize_keys
    end
  end
end
