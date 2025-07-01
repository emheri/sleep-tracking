class User < ApplicationRecord
  has_secure_password

  validates :email, presence: true,
                    uniqueness: true,
                    format: { with: URI::MailTo::EMAIL_REGEXP, message: "is invalid" }
  validates :password, presence: true, length: { minimum: 6 }

  has_many :sleep_times, dependent: :destroy
end
