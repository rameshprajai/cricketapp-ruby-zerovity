class CreateCoreTables < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.date :date_of_birth, null: false
      t.string :phone
      t.string :password_digest
      t.datetime :activated_at
      t.boolean :email_updates, null: false, default: false
      t.boolean :sms_updates, null: false, default: false
      t.boolean :admin, null: false, default: false
      t.timestamps
    end
    add_index :users, :email, unique: true

    create_table :juniors do |t|
      t.references :user, null: false, foreign_key: true
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.date :date_of_birth, null: false
      t.timestamps
    end

    create_table :membership_requests do |t|
      t.references :user, null: false, foreign_key: true
      t.references :junior, foreign_key: true
      t.string :involvement, null: false
      t.string :address_line, null: false
      t.string :town, null: false
      t.string :postcode, null: false
      t.text :reason, null: false
      t.integer :status, null: false, default: 0
      t.datetime :reviewed_at
      t.timestamps
    end

    create_table :teams do |t|
      t.string :name, null: false
      t.text :description
      t.timestamps
    end
    add_index :teams, :name, unique: true

    create_table :fixtures do |t|
      t.references :team, null: false, foreign_key: true
      t.string :opponent, null: false
      t.string :venue, null: false
      t.datetime :starts_at, null: false
      t.boolean :home, null: false, default: true
      t.integer :result
      t.string :our_score
      t.string :their_score
      t.timestamps
    end
    add_index :fixtures, :starts_at

    create_table :news_articles do |t|
      t.string :title, null: false
      t.text :body, null: false
      t.datetime :published_at
      t.timestamps
    end
  end
end
