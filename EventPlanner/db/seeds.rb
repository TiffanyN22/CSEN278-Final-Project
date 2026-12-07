# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Seeding categories..."
social = Category.find_or_create_by!(name: "Social")
academic = Category.find_or_create_by!(name: "Academic")
workshop = Category.find_or_create_by!(name: "Workshop")
sports = Category.find_or_create_by!(name: "Sports & Fitness")

# If db:seed is ran multiple times, keep the existing users
puts "Seeding sample users..."
tiffany = User.find_by(username: "Tiffany") || User.find_by(email: "tiffany@scu.edu") || User.create!(
  username: "Tiffany",
  email: "tiffany@scu.edu",
  password: "Password123",
  password_confirmation: "Password123"
)

calissa = User.find_by(username: "Calissa") || User.find_by(email: "calissa@scu.edu") || User.create!(
  username: "Calissa",
  email: "calissa@scu.edu",
  password: "password123",
  password_confirmation: "password123"
)

alex = User.find_by(username: "Alex") || User.find_by(email: "alex@scu.edu") || User.create!(
  username: "Alex",
  email: "alex@scu.edu",
  password: "password123",
  password_confirmation: "password123"
)

puts "Seeding sample events..."
gingerbread = Event.find_or_create_by!(name: "Gingerbread Decorating", organizer: tiffany) do |event|
  event.description = "Join us for friendly competition perfect for the holiday season!"
  event.date = Time.zone.now + 7.days
  event.location = "SCDI 2301"
  event.category = social
end

study_jam = Event.find_or_create_by!(name: "CSEN 278 Final Review Session", organizer: calissa) do |event|
  event.description = "Collaborative study session!"
  event.date = Time.zone.now + 3.days
  event.location = "Learning Commons 105"
  event.category = academic
end

rails_workshop = Event.find_or_create_by!(name: "Intro to Ruby on Rails Workshop", organizer: calissa) do |event|
  event.description = "Hands-on walkthrough of basic Ruby on Rails concepts. No experience required to join!"
  event.date = Time.zone.now + 14.days
  event.location = "Heafey 210"
  event.category = workshop
end

puts "Seeding sample registrations..."
Registration.find_or_create_by!(user: calissa, event: gingerbread) do |registration|
  registration.notes = "I'm excited to join!"
end

Registration.find_or_create_by!(user: alex, event: gingerbread) do |registration|
  registration.notes = "Bringing snacks!"
end

Registration.find_or_create_by!(user: tiffany, event: study_jam) do |registration|
  registration.notes = "Excited to review together"
end

puts "Done! Database now has #{User.count} users, #{Category.count} categories, #{Event.count} events, and #{Registration.count} registrations."