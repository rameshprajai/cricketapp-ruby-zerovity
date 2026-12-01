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

ActiveRecord::Schema[8.1].define(version: 2026_12_01_000000) do
  create_table "fixtures", force: :cascade do |t|
    t.integer "team_id", null: false
    t.string "opponent", null: false
    t.string "venue", null: false
    t.datetime "starts_at", null: false
    t.boolean "home", default: true, null: false
    t.integer "result"
    t.string "our_score"
    t.string "their_score"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["starts_at"], name: "index_fixtures_on_starts_at"
    t.index ["team_id"], name: "index_fixtures_on_team_id"
  end

  create_table "juniors", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.date "date_of_birth", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_juniors_on_user_id"
  end

  create_table "membership_requests", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "junior_id"
    t.string "involvement", null: false
    t.string "address_line", null: false
    t.string "town", null: false
    t.string "postcode", null: false
    t.text "reason", null: false
    t.integer "status", default: 0, null: false
    t.datetime "reviewed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["junior_id"], name: "index_membership_requests_on_junior_id"
    t.index ["user_id"], name: "index_membership_requests_on_user_id"
  end

  create_table "news_articles", force: :cascade do |t|
    t.string "title", null: false
    t.text "body", null: false
    t.datetime "published_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "teams", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_teams_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "email", null: false
    t.date "date_of_birth", null: false
    t.string "phone"
    t.string "password_digest"
    t.datetime "activated_at"
    t.boolean "email_updates", default: false, null: false
    t.boolean "sms_updates", default: false, null: false
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "fixtures", "teams"
  add_foreign_key "juniors", "users"
  add_foreign_key "membership_requests", "juniors"
  add_foreign_key "membership_requests", "users"
end
