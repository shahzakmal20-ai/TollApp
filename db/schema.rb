# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_10_07_204227) do
  create_table "payments", force: :cascade do |t|
    t.integer "toll_record_id", null: false
    t.decimal "amount"
    t.string "method"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["toll_record_id"], name: "index_payments_on_toll_record_id"
  end

  create_table "pricing_rules", force: :cascade do |t|
    t.integer "vehicle_type_id", null: false
    t.decimal "fixed_rate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["vehicle_type_id"], name: "index_pricing_rules_on_vehicle_type_id"
  end

  create_table "toll_plazas", force: :cascade do |t|
    t.string "name"
    t.string "location"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "toll_records", force: :cascade do |t|
    t.integer "vehicle_id", null: false
    t.integer "toll_plaza_id", null: false
    t.integer "operator_id"
    t.decimal "amount"
    t.string "payment_status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["toll_plaza_id"], name: "index_toll_records_on_toll_plaza_id"
    t.index ["vehicle_id"], name: "index_toll_records_on_vehicle_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "role"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  create_table "vehicle_types", force: :cascade do |t|
    t.string "name"
    t.decimal "base_rate"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "vehicles", force: :cascade do |t|
    t.string "plate_no"
    t.string "owner_name"
    t.integer "vehicle_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["vehicle_type_id"], name: "index_vehicles_on_vehicle_type_id"
  end

  add_foreign_key "payments", "toll_records"
  add_foreign_key "pricing_rules", "vehicle_types"
  add_foreign_key "toll_records", "toll_plazas"
  add_foreign_key "toll_records", "vehicles"
  add_foreign_key "vehicles", "vehicle_types"
end
