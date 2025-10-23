class Payment < ApplicationRecord
  belongs_to :toll_record
  

  validates :amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :status, inclusion: { in: %w[pending success failed] }
  validates :method, inclusion: { in: %w[cash card online] }
end
