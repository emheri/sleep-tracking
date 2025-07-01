module SleepTimes
  class ClockIn
    class AlreadyClockedInError < StandardError; end

    DEFAULT_SLEEP_DURATION = 12.hours

    attr_reader :user

    def initialize(user)
      @user = user
    end

    def call
      active_sleep_time = user.sleep_times.find_by(wake_up_at: nil)

      if active_sleep_time
        if active_sleep_time.sleep_at + DEFAULT_SLEEP_DURATION > Time.current
          raise AlreadyClockedInError, "You are already clocked in."
        else
          auto_clock_out(active_sleep_time)
        end
      end

      sleep_time = user.sleep_times.create!(sleep_at: Time.current)
      sleep_time
    end

    private

    def auto_clock_out(sleep_time)
      sleep_time.update(wake_up_at: sleep_time.sleep_at + DEFAULT_SLEEP_DURATION)
    end
  end
end
