# db/seeds.rb
require "faker"

puts "Clearing old data..."

Note.delete_all
ClientTag.delete_all if defined?(ClientTag)
Tag.delete_all if defined?(Tag)
Client.delete_all

puts "Creating demo user..."

demo_user = User.find_or_create_by!(email: "demo@example.com") do |user|
  user.password = "password"
  user.password_confirmation = "password"
  user.name = "Demo User"
end

statuses   = Client.statuses.keys       # ["lead", "active", "archived"]
note_types = Note.note_types.keys       # ["call", "meeting", "email", "other"]

puts "Creating demo clients + notes..."

10.times do
  client = demo_user.clients.create!(
    name:    Faker::Name.name,
    company: Faker::Company.name,
    email:   Faker::Internet.email,
    phone:   Faker::PhoneNumber.phone_number,
    status:  statuses.sample
  )

  rand(3..8).times do
    client.notes.create!(
      note_type: note_types.sample,
      content:   Faker::Lorem.paragraphs(number: rand(1..3)).join("\n\n")
    )
  end
end

puts "Done! Demo user: demo@example.com / password"
