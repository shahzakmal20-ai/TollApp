class CreatePricingRules < ActiveRecord::Migration[8.0]
  def change
    create_table :pricing_rules do |t|
      t.references :vehicle_type, null: false, foreign_key: true
      t.decimal :fixed_rate

      t.timestamps
    end
  end
end
