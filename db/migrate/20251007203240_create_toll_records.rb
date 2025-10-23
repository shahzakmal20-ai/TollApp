class CreateTollRecords < ActiveRecord::Migration[8.0]
  def change
    create_table :toll_records do |t|
      t.references :vehicle, null: false, foreign_key: true
      t.references :toll_plaza, null: false, foreign_key: true
      t.integer :operator_id
      t.decimal :amount
      t.string :payment_status

      t.timestamps
    end
  end
end
