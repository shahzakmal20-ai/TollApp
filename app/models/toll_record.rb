class TollRecord < ApplicationRecord
  belongs_to :vehicle
  belongs_to :toll_plaza
    # belongs_to :operator, class_name: "User", foreign_key: "operator_id"
  has_one :payment

  validates :vehicle_id, :toll_plaza_id, presence: true
  validates :payment_status, inclusion: { in: %w[pending paid] }
 def paid?
    payment && payment.status.to_s.downcase.in?(%w[paid success failed])
 end



end
