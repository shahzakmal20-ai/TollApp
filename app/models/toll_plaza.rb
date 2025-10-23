class TollPlaza < ApplicationRecord
  has_many :toll_records

  validates :name, presence: true, uniqueness: true
  validates :location, presence: true
end
