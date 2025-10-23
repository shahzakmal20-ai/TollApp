class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
 
 
 
 
  has_many :toll_records, foreign_key: :operator_id
  

  # Define user roles
  enum :role, { operator: "operator", admin: "admin" }, default: "operator"

  validates :role, presence: true

  

end
