require 'rails_helper'

RSpec.describe Api::V1::FollowsController, type: :controller do
  render_views

  let(:user) { create(:user) }
  let(:followed_user) { create(:user) }
  let(:auth_headers) { auth_headers_for(user) }

  before do
    request.headers.merge!(auth_headers)
  end

  describe "GET #feed" do
    let!(:follow) { create(:follow, follower: user, followed: followed_user) }
    let!(:sleep_time) { create(:sleep_time, user: followed_user, sleep_at: 1.day.ago, wake_up_at: Time.current) }

    it "returns the sleep feed of followed users" do
      get :feed, format: :json
      expect(response).to have_http_status(:success)
      expect(json_response).to be_present
      expect(json_response.first['user']['id']).to eq(followed_user.id)
    end
  end

  describe "POST #follow_user" do
    context 'when following a new user' do
      it "follows a user" do
        post :follow_user, params: { id: followed_user.id }, format: :json
        expect(response).to have_http_status(:ok)
        expect(json_response['message']).to eq("You are now following #{followed_user.email}.")
      end
    end

    context 'when following self' do
      it "raises an error when trying to follow oneself" do
        post :follow_user, params: { id: user.id }, format: :json
        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq("You cannot follow yourself.")
      end
    end

    context 'when already following the user' do
      let!(:follow) { create(:follow, follower: user, followed: followed_user) }

      it "raises an error when already following the user" do
        post :follow_user, params: { id: followed_user.id }, format: :json
        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq("Validation failed: Follower You are already following this user.")
      end
    end
  end

  describe "DELETE #unfollow_user" do
    context 'when unfollowing a user that is followed' do
      let!(:follow) { create(:follow, follower: user, followed: followed_user) }

      it "unfollows a user" do
        delete :unfollow_user, params: { id: followed_user.id }, format: :json
        expect(response).to have_http_status(:ok)
        expect(json_response['message']).to eq("You have unfollowed #{followed_user.email}.")
      end
    end

    context 'when trying unfollow self' do
      it "raises an error" do
        delete :unfollow_user, params: { id: user.id }, format: :json
        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq("You cannot unfollow yourself.")
      end
    end

    context 'when not following the user' do
      it 'raises an error' do
        delete :unfollow_user, params: { id: followed_user.id }, format: :json
        expect(response).to have_http_status(:unprocessable_entity)
        expect(json_response['error']).to eq("You are not following this user.")
      end
    end
  end
end
