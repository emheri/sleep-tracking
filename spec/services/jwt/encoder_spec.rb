require 'rails_helper'

RSpec.describe Jwt::Encoder do
  describe '.encode' do
    let(:user) { FactoryBot.create(:user) }
    let(:expected_expiration_time) { 1.day.from_now.to_i }

    it 'encodes the user id and expiration time into a JWT token', :aggregate_failure do
      access_token, exp = described_class.encode(user:)

      decoded_token = JWT.decode(access_token, described_class::SECRET_KEY, true, { algorithm: 'HS256' }).first

      expect(decoded_token['user_id']).to eq(user.id)
      expect(decoded_token['exp']).to eq(expected_expiration_time)
    end
  end
end
