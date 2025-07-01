FactoryBot.define do
  factory :user do
    email { Faker::Internet.email }
    password { '1234qwer' }
  end
end
