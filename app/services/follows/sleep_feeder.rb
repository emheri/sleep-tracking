module Follows
  class SleepFeeder
    attr_reader :user

    def initialize(user:)
      @user = user
    end

    def call
      SleepTime.includes(:user)
               .where(user: user.followings)
               .where("sleep_at >= ?", 1.week.ago.beginning_of_day)
               .where.not(sleep_at: nil)
               .order(Arel.sql("EXTRACT(EPOCH FROM (wake_up_at - sleep_at)) DESC"))
    end
  end
end
