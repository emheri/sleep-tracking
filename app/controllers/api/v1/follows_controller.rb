module Api
  module V1
    class FollowsController < ApplicationController
      def feed
        sleep_feeder = Follows::SleepFeeder.new(user: current_user).call
        render :feed, locals: { sleep_times: sleep_feeder }
      end

      def follow_user
        followed = User.find(params[:id])
        Follows::FollowUser.new(follower: current_user, followed: followed).call
        render json: { message: "You are now following #{followed.email}." }, status: :ok
      rescue Follows::FollowUser::FollowingError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end

      def unfollow_user
        followed = User.find(params[:id])
        Follows::UnfollowUser.new(follower: current_user, followed: followed).call
        render json: { message: "You have unfollowed #{followed.email}." }, status: :ok
      rescue Follows::UnfollowUser::UnfollowingError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end
    end
  end
end
