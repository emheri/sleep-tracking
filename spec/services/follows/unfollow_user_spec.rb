require 'rails_helper'

RSpec.describe Follows::UnfollowUser do
  let(:follower) { create(:user) }
  let(:followed) { create(:user) }
  let!(:follow) { create(:follow, follower: follower, followed: followed) }

  describe '#call' do
    context 'when unfollowing a user' do
      it 'removes the followed user from the follower\'s followings' do
        expect { described_class.new(follower:, followed:).call }.to change { follower.followings.count }.by(-1)
      end
    end

    context 'when trying to unfollow oneself' do
      it 'raises an error' do
        expect { described_class.new(follower:, followed: follower).call }.to raise_error(Follows::UnfollowUser::UnfollowingError, "You cannot unfollow yourself.")
      end
    end

    context 'when the follower does not follow the user' do
      let(:unfollowed_user) { create(:user) }

      it 'does not raise an error and does not change followings' do
        expect { described_class.new(follower:, followed: unfollowed_user).call }.to raise_error(Follows::UnfollowUser::UnfollowingError, "You are not following this user.")
      end
    end
  end
end
