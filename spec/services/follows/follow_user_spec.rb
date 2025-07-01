require 'rails_helper'

RSpec.describe Follows::FollowUser do
  let(:follower) { create(:user) }
  let(:followed) { create(:user) }

  describe '#call' do
    context 'when following a user' do
      it 'adds the followed user to the follower\'s followings' do
        service = described_class.new(follower: follower, followed: followed)
        expect { service.call }.to change { follower.followings.count }.by(1)
      end
    end

    context 'when trying to follow oneself' do
      it 'raises an error' do
        service = described_class.new(follower: follower, followed: follower)
        expect { service.call }.to raise_error(Follows::FollowUser::FollowingError, "You cannot follow yourself.")
      end
    end

    context 'when the follower already follows the user' do
      before do
        follower.followings << followed
      end

      it 'raises an error' do
        service = described_class.new(follower: follower, followed: followed)
        expect { service.call }.to raise_error(Follows::FollowUser::FollowingError, "Validation failed: Follower You are already following this user.")
      end
    end
  end
end
