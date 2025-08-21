class User < ApplicationRecord
  has_secure_password
  belongs_to :role
  has_many :job_applications, dependent: :destroy
  validates :name, presence: true
  validates :email, uniqueness: :true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }
end
