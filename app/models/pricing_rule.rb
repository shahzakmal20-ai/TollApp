class PricingRule < ApplicationRecord
  belongs_to :vehicle_type

  validates :fixed_rate, presence: true, numericality: { greater_than: 0 }
  validates :vehicle_type_id, presence: true, uniqueness: true
end
