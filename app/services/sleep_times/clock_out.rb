module SleepTimes
  class ClockOut
    class NoActiveSleepError < StandardError; end

    attr_reader :user

    def initialize(user)
      @user = user
    end

    def call
      active_sleep = user.sleep_times.find_by(wake_up_at: nil)

      raise NoActiveSleepError, "No active sleep time found for user." unless active_sleep

      active_sleep.update!(wake_up_at: Time.current)
      active_sleep
    end
  end
end
