module Api
  module V1
    class SleepTimesController < ApplicationController
      def index
        sleep_times = current_user.sleep_times.order(created_at: :desc)
        render :index, locals: { sleep_times: sleep_times }, status: :ok
      end

      def clock_in
        sleep_time = SleepTimes::ClockIn.new(current_user).call
        render :show, locals: { sleep_time: sleep_time }, status: :created
      rescue SleepTimes::ClockIn::AlreadyClockedInError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end

      def clock_out
        sleep_time = SleepTimes::ClockOut.new(current_user).call
        render :show, locals: { sleep_time: sleep_time }, status: :ok
      rescue SleepTimes::ClockOut::NoActiveSleepError => e
        render json: { error: e.message }, status: :unprocessable_entity
      end
    end
  end
end
