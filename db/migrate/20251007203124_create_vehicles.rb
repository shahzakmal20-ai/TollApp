class CreateVehicles < ActiveRecord::Migration[8.0]
  def change
    create_table :vehicles do |t|
      t.string :plate_no
      t.string :owner_name
      t.references :vehicle_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
