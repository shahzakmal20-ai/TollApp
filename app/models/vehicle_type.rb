class VehicleType < ApplicationRecord
  has_many :vehicles
  has_one :pricing_rule


  validates :name, presence: true, uniqueness: true
  validates :base_rate, presence: true, numericality: { greater_than: 0 }
end
