class Vehicle < ApplicationRecord
  belongs_to :vehicle_type
  has_many :toll_records

   validates :plate_no, presence: true, uniqueness: true
  validates :owner_name, presence: true, length: { minimum: 3 }
end
