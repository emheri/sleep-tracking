require 'rails_helper'

RSpec.describe Jwt::Decoder do
  describe '.decode' do
    let(:user) { FactoryBot.create(:user) }
    let(:token) { Jwt::Encoder.encode(user:).first }

    it 'decodes a valid JWT token', :aggregate_failure do
      decoded_token = described_class.decode(token:)

      expect(decoded_token).to be_a(Hash)
      expect(decoded_token[:user_id]).to eq(user.id)
    end

    it 'raises an error for an invalid token' do
      expect { described_class.decode(token: 'invalid.token') }.to raise_error(JWT::DecodeError)
    end

    it 'raises an error for an expired token' do
      allow(JWT).to receive(:decode).and_raise(JWT::ExpiredSignature)

      expect { described_class.decode(token:) }.to raise_error(JWT::ExpiredSignature)
    end
  end
end
