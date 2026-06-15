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

ActiveRecord::Schema[7.0].define(version: 2026_06_15_192952) do
  create_table "areas", force: :cascade do |t|
    t.string "name"
    t.string "department"
    t.string "map"
    t.text "notes"
    t.boolean "special_access", default: false, null: false
    t.boolean "deleted", default: false, null: false
    t.integer "location_id"
    t.integer "floor_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "computer_activity_logs", force: :cascade do |t|
    t.integer "computer_id"
    t.string "ip"
    t.datetime "activity_date", precision: nil
    t.string "action"
    t.string "username"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "computers", force: :cascade do |t|
    t.string "ip"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "current_username"
    t.string "previous_username"
    t.datetime "last_ping", precision: nil
    t.integer "location_id"
    t.datetime "last_user_activity", precision: nil
    t.integer "area_id"
    t.boolean "offline", default: false, null: false
    t.string "hostname"
    t.integer "image_id"
    t.integer "floor_id"
    t.string "general_usage"
    t.index ["location_id"], name: "index_computers_on_location_id"
  end

  create_table "floors", force: :cascade do |t|
    t.string "name"
    t.integer "position"
    t.boolean "deleted", default: false, null: false
    t.string "map"
    t.integer "location_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "images", force: :cascade do |t|
    t.string "name"
    t.string "os_name"
    t.string "os_version"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.boolean "deleted", default: false, null: false
  end

  create_table "locations", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
    t.string "map"
    t.string "ip_subnets"
    t.boolean "active", default: true, null: false
    t.boolean "deleted", default: false, null: false
    t.string "address"
  end

  create_table "servers", force: :cascade do |t|
    t.string "hostname"
    t.string "public_ip"
    t.string "local_ip"
    t.string "local_hostname"
    t.boolean "public_ip_used"
    t.boolean "local_ip_used"
    t.datetime "last_ping", precision: nil
    t.string "local_used_by"
    t.string "public_used_by"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "software_packages", force: :cascade do |t|
    t.string "name"
    t.string "version"
    t.string "note"
    t.integer "image_id"
    t.datetime "created_at", precision: nil, null: false
    t.datetime "updated_at", precision: nil, null: false
  end

end
