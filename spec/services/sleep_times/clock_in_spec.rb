require 'rails_helper'

RSpec.describe SleepTimes::ClockIn do
  let(:user) { create(:user) }
  let(:service) { described_class.new(user) }

  describe '#call' do
    context 'when user is not clocked in' do
      it 'creates a new sleep time record' do
        expect { service.call }.to change { user.sleep_times.count }.by(1)
      end
    end

    context 'when user is already clocked in' do
      before do
        user.sleep_times.create!(sleep_at: Time.current)
      end

      it 'raises AlreadyClockedInError' do
        expect { service.call }.to raise_error(SleepTimes::ClockIn::AlreadyClockedInError)
      end
    end

    context 'when user forgot to clock out more than 12 hours ago' do
      let(:old_sleep_time) { user.sleep_times.create!(sleep_at: 13.hours.ago) }

      it 'auto clocks out the old sleep time' do
        expect { service.call }.to change { old_sleep_time.reload.wake_up_at }.from(nil).to be_present
      end
    end
  end
end
