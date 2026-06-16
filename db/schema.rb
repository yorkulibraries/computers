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

ActiveRecord::Schema[8.1].define(version: 2026_06_15_192952) do
  create_table "areas", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.boolean "deleted", default: false, null: false
    t.string "department"
    t.integer "floor_id"
    t.integer "location_id"
    t.string "map"
    t.string "name"
    t.text "notes"
    t.boolean "special_access", default: false, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "computer_activity_logs", force: :cascade do |t|
    t.string "action"
    t.datetime "activity_date", precision: nil
    t.integer "computer_id"
    t.datetime "created_at", precision: nil, null: false
    t.string "ip"
    t.datetime "updated_at", precision: nil, null: false
    t.string "username"
  end

  create_table "computers", force: :cascade do |t|
    t.integer "area_id"
    t.datetime "created_at", precision: nil, null: false
    t.string "current_username"
    t.integer "floor_id"
    t.string "general_usage"
    t.string "hostname"
    t.integer "image_id"
    t.string "ip"
    t.datetime "last_ping", precision: nil
    t.datetime "last_user_activity", precision: nil
    t.integer "location_id"
    t.boolean "offline", default: false, null: false
    t.string "previous_username"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["location_id"], name: "index_computers_on_location_id"
  end

  create_table "floors", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.boolean "deleted", default: false, null: false
    t.integer "location_id"
    t.string "map"
    t.string "name"
    t.integer "position"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "images", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.boolean "deleted", default: false, null: false
    t.string "name"
    t.string "os_name"
    t.string "os_version"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "locations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "address"
    t.datetime "created_at", precision: nil, null: false
    t.boolean "deleted", default: false, null: false
    t.string "ip_subnets"
    t.string "map"
    t.string "name"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "servers", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "hostname"
    t.datetime "last_ping", precision: nil
    t.string "local_hostname"
    t.string "local_ip"
    t.boolean "local_ip_used"
    t.string "local_used_by"
    t.string "public_ip"
    t.boolean "public_ip_used"
    t.string "public_used_by"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "software_packages", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.integer "image_id"
    t.string "name"
    t.string "note"
    t.datetime "updated_at", precision: nil, null: false
    t.string "version"
  end

  add_foreign_key "computers", "locations"
end
