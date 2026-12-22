# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

SEED_PASSWORD = "password123"

def seed_user(username:, email:)
  user = User.find_by(username: username)
  return user if user

  User.create!(username: username, email: email, password: SEED_PASSWORD, password_confirmation: SEED_PASSWORD)
end

def seed_event(creator:, title:, date:, location:, details:)
  event = Event.find_by(title: title, creator_id: creator.id)
  return event if event

  Event.create!(creator: creator, title: title, date: date, location: location, details: details)
end

alice = seed_user(username: "alice", email: "alice@example.com")
bob   = seed_user(username: "bob",   email: "bob@example.com")
carol = seed_user(username: "carol", email: "carol@example.com")

team_meeting = seed_event(
  creator: alice,
  title: "Weekly Team Sync",
  date: 2.weeks.from_now.to_time.change(hour: 10, min: 0),
  location: "Conference Room A",
  details: "Catch up on ongoing tasks and blockers."
)

hackathon = seed_event(
  creator: bob,
  title: "Ruby on Rails Hackathon",
  date: 1.month.from_now.to_time.change(hour: 9, min: 0),
  location: "Innovation Lab",
  details: "Build something cool in 24 hours. Laptops provided, bring snacks."
)

book_club = seed_event(
  creator: carol,
  title: "Book Club",
  date: 1.week.from_now.to_time.change(hour: 18, min: 30),
  location: "Alice's apartment",
  details: "This month: 'The Pragmatic Programmer'. Everyone must read chapter 1-5."
)

puts "Seeded #{User.count} users and #{Event.count} events."
puts "Login with any username (alice, bob, carol) and password: #{SEED_PASSWORD}"
