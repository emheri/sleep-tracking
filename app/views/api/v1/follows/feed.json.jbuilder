json.array! sleep_times do |record|
  json.id record.id
  json.sleep_at record.sleep_at
  json.wake_up_at record.wake_up_at
  json.duration record.duration
  json.user do
    json.id record.user.id
    json.email record.user.email
  end
end
