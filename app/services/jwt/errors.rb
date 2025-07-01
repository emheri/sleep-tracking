module Jwt
  module Errors
    class AuthenticationError < StandardError
      def initialize(msg = "Authentication failed")
        super
      end
    end

    class ExpiredTokenError < StandardError
      def initialize(msg = "Token has expired")
        super
      end
    end

    class InvalidTokenError < StandardError
      def initialize(msg = "Invalid token")
        super
      end
    end

    class MissingTokenError < StandardError
      def initialize(msg = "Missing token")
        super
      end
    end
  end
end
