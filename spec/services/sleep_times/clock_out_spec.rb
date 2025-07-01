require 'rails_helper'

RSpec.describe SleepTimes::ClockOut do
  let(:user) { create(:user) }
  let(:service) { described_class.new(user) }

  describe '#call' do
    context 'when user has an active sleep time' do
      let!(:active_sleep_time) { user.sleep_times.create!(sleep_at: Time.current) }

      it 'updates the wake_up_at time to current time' do
        expect { service.call }.to change { active_sleep_time.reload.wake_up_at }.from(nil).to be_present
      end
    end

    context 'when user does not have an active sleep time' do
      it 'raises NoActiveSleepError' do
        expect { service.call }.to raise_error(SleepTimes::ClockOut::NoActiveSleepError, "No active sleep time found for user.")
      end
    end
  end
end
