class User < ApplicationRecord
  has_secure_password

  enum :role, {
    admin: 0,
    customer: 1,
    delivery_partner: 2
  }

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true

  has_many :orders, foreign_key: :customer_id
end
