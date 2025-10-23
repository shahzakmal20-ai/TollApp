# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
rails g model VehicleType name:string base_rate:decimal
rails g model Vehicle plate_no:string owner_name:string vehicle_type:references
rails g model TollPlaza name:string location:string
rails g model TollRecord vehicle:references toll_plaza:references operator_id:integer amount:decimal payment_status:string
rails g model Payment toll_record:references amount:decimal method:string status:string
rails g model PricingRule vehicle_type:references fixed_rate:decimal
