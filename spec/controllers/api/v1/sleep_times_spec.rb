require 'rails_helper'

RSpec.describe Api::V1::SleepTimesController, type: :controller do
  render_views

  let(:user) { create(:user) }
  let(:auth_headers) { auth_headers_for(user) }

  before do
    request.headers.merge!(auth_headers)
  end

  describe 'GET #index' do
    let!(:records) { create_list(:sleep_time, 3, user: user) }

    it 'returns the user\'s sleep times', :aggregate_failures do
      get :index, format: :json

      expect(response).to have_http_status(:ok)
      expect(json_response).to be_an(Array)
      expect(json_response.size).to eq(3)
    end
  end

  describe 'POST #clock_in' do
    context 'when user is not already clocked in' do
      it 'creates a new sleep record', :aggregate_failures do
        expect {
          post :clock_in, format: :json
        }.to change { user.sleep_times.count }.by(1)

        expect(response).to have_http_status(:created)
        expect(json_response).to include('id', 'sleep_at', 'wake_up_at', 'duration')
      end
    end

    context 'when user is already clocked in' do
      before { user.sleep_times.create!(sleep_at: 1.hour.ago) }

      it 'returns error response', :aggregate_failures do
        post :clock_in, format: :json

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq('You are already clocked in.')
      end
    end

    context 'when user forgot to clock out (older than 12h)' do
      let!(:old_sleep) { user.sleep_times.create!(sleep_at: 13.hours.ago) }

      it 'auto clocks out old and creates new one', :aggregate_failures do
        post :clock_in, format: :json

        expect(response).to have_http_status(:created)
        expect(json_response['wake_up_at']).to be_nil
        expect(old_sleep.reload.wake_up_at).to be_within(1.second).of(old_sleep.sleep_at + 12.hours)
      end
    end
  end

  describe 'PATCH #clock_out' do
    context 'when there is an active record' do
      let!(:sleep_time) { user.sleep_times.create!(sleep_at: 2.hours.ago) }

      it 'clocks out and sets wake_up_at', :aggregate_failures do
        patch :clock_out, format: :json

        expect(response).to have_http_status(:ok)
        expect(json_response['wake_up_at']).to be_present
      end
    end

    context 'when no active record exists' do
      it 'returns error', :aggregate_failures do
        patch :clock_out, format: :json

        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq('No active sleep time found for user.')
      end
    end
  end
end
