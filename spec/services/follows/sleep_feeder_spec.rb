require 'rails_helper'

RSpec.describe Follows::SleepFeeder do
  let(:user) { create(:user) }
  let(:followed_user) { create(:user) }
  let!(:sleep_time) { create(:sleep_time, user: followed_user, sleep_at: 1.day.ago, wake_up_at: Time.current) }

  before do
    user.followings << followed_user
  end

  describe '#call' do
    it 'returns sleep times of followed users from the last week' do
      feeder = described_class.new(user: user)
      sleep_times = feeder.call

      expect(sleep_times).to be_present
      expect(sleep_times.first.user).to eq(followed_user)
      expect(sleep_times.first.sleep_at).to be_within(1.minute).of(1.day.ago)
    end

    it 'does not include sleep times older than one week' do
      old_sleep_time = create(:sleep_time, user: followed_user, sleep_at: 2.weeks.ago, wake_up_at: 1.week.ago)
      feeder = described_class.new(user: user)
      sleep_times = feeder.call

      expect(sleep_times).not_to include(old_sleep_time)
    end
  end
end
