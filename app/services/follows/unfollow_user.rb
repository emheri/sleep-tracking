module Follows
  class UnfollowUser
    class UnfollowingError < StandardError; end

    attr_reader :follower, :followed

    def initialize(follower:, followed:)
      @follower = follower
      @followed = followed
    end

    def call
      raise UnfollowingError, "You cannot unfollow yourself." if follower == followed
      raise UnfollowingError, "You are not following this user." unless follower.followings.exists?(followed.id)

      follower.followings.destroy(followed)
    end
  end
end
