module ControllerHelpers
  def json_response
    JSON.parse(response.body)
  end

  def auth_headers_for(user)
    token, = Jwt::Encoder.encode(user:)
    { 'Authorization' => "Bearer #{token}" }
  end
end
