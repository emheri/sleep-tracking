FactoryBot.define do
  factory :sleep_time do
    user
    sleep_at { Time.current }
    wake_up_at { nil }
  end
end
