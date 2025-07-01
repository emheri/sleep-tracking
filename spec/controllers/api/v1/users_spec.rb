require 'rails_helper'

RSpec.describe Api::V1::UsersController, type: :controller do
  describe 'POST /api/v1/users' do
    context 'when the request is valid' do
      let(:valid_attributes) do
        {
          email: Faker::Internet.email,
          password: '1234qwer'
        }
      end

      it 'creates a new user and returns a success message', :aggregate_failures do
        post :create, params: { user: valid_attributes }

        expect(response).to have_http_status(:created)
        expect(json_response).to include('message')
        expect(json_response['message']).to eq('User created successfully')
      end
    end

    context 'when the request is invalid' do
      let(:invalid_attributes) do
        {
          email: 'invalid_email',
          password: '1234'
        }
      end

      it 'returns an error message and status unprocessable_entity', :aggregate_failures do
        post :create, params: { user: invalid_attributes }

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response).to include('errors')
        expect(json_response['errors']).to include("Email is invalid", "Password is too short (minimum is 6 characters)")
      end
    end
  end
end
