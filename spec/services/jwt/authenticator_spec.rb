require 'rails_helper'

RSpec.describe Jwt::Authenticator do
  describe '.call' do
    let(:user) { FactoryBot.create(:user) }
    let(:token) { Jwt::Encoder.encode(user:).first }
    let(:headers) { { 'Authorization' => "Bearer #{token}" } }

    context 'when the token is valid' do
      it 'returns the user' do
        result = described_class.call(headers: headers)
        expect(result).to eq(user)
      end
    end

    context 'when the token is missing' do
      it 'raises a MissingTokenError' do
        expect {
          described_class.call(headers: {})
        }.to raise_error(Jwt::Errors::MissingTokenError)
      end
    end
  end
end
