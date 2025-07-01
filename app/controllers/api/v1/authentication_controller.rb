module Api
  module V1
    class AuthenticationController < ApplicationController
      skip_before_action :authorize_request

      def login
        user = User.find_by(email: params[:email])

        if user&.authenticate(params[:password])
          access_token, exp = Jwt::Encoder.encode(user:)
          render json: { access_token: access_token, exp: exp }, status: :ok
        else
          render json: { error: "Invalid email or password" }, status: :unauthorized
        end
      end
    end
  end
end
