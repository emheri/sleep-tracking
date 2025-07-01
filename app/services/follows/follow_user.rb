module Follows
  class FollowUser
    class FollowingError < StandardError; end

    attr_reader :follower, :followed

    def initialize(follower:, followed:)
      @follower = follower
      @followed = followed
    end

    def call
      raise FollowingError, "You cannot follow yourself." if follower == followed

      follower.followings << followed
    rescue ActiveRecord::RecordInvalid => e
      raise FollowingError, e.message
    end
  end
end
