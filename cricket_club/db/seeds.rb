# Safe to run more than once.
if (email = ENV["ADMIN_EMAIL"]).present?
  admin = User.find_or_initialize_by(email: email)
  admin.assign_attributes(first_name: admin.first_name || "Site", last_name: admin.last_name || "Admin",
                          date_of_birth: admin.date_of_birth || Date.new(1990, 1, 1),
                          admin: true, activated_at: admin.activated_at || Time.current)
  admin.password = ENV.fetch("ADMIN_PASSWORD")
  admin.save!
  puts "Admin ready: #{admin.email}"
end

if Rails.env.development?
  team = Team.find_or_create_by!(name: "Sample 1st XI") { |t| t.description = "Sample team. Edit or delete in Admin." }
  unless team.fixtures.exists?
    team.fixtures.create!(opponent: "Sample Opponents", venue: "Home Ground", starts_at: 1.week.from_now)
    team.fixtures.create!(opponent: "Sample Visitors", venue: "Away Ground", home: false,
                          starts_at: 1.week.ago, result: :won, our_score: "180/6", their_score: "150 all out")
  end
  NewsArticle.find_or_create_by!(title: "Sample news item") do |a|
    a.body = "This is placeholder text. Edit or delete it in Admin."
    a.published_at = Time.current
  end
end
