class SleepTime < ApplicationRecord
  belongs_to :user

  validates :sleep_at, presence: true
  validates :wake_up_at, comparison: { greater_than: :sleep_at }, allow_nil: true

  def duration
    return nil unless sleep_at && wake_up_at

    total_seconds = (wake_up_at - sleep_at).to_i
    hours = total_seconds / 3600
    minutes = (total_seconds % 3600) / 60
    seconds = total_seconds % 60

    parts = []
    parts << "#{hours}h" if hours.positive?
    parts << "#{minutes}m" if minutes.positive?
    parts << "#{seconds}s" if seconds.positive?
    parts.join(" ")
  end
end
