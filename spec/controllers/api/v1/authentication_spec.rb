require 'rails_helper'

RSpec.describe Api::V1::AuthenticationController, type: :controller do
  describe 'POST /api/v1/login' do
    let(:user) { create(:user) }

    context 'when the request is valid' do
      it 'returns access token and expiration time', :aggregate_failures do
        post :login, params: { email: user.email, password: '1234qwer' }

        expect(response).to have_http_status(:ok)
        expect(json_response).to include('access_token', 'exp')
        expect(json_response['access_token']).to be_present
        expect(json_response['exp']).to be_present
      end
    end

    context 'when the request is invalid' do
      it 'returns an unauthorized status', :aggregate_failures do
        post :login, params: { email: user.email, password: 'wrongpassword' }

        expect(response).to have_http_status(:unauthorized)
        expect(json_response).to include('error')
        expect(json_response['error']).to eq('Invalid email or password')
      end
    end
  end
end
