class Order < ApplicationRecord
  belongs_to :customer, class_name: "User"
  belongs_to :delivery_partner, class_name: "User", optional: true

  before_validation :set_default_status

  validates :status, presence: true

  private

  def set_default_status
    self.status ||= "pending"
  end
end
