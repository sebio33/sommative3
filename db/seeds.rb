puts "Clearing database..."

StatLine.destroy_all
Contract.destroy_all
Game.destroy_all
Coach.destroy_all
Player.destroy_all
Team.destroy_all

puts "Seeding teams, coaches, players, contracts..."

10.times do
  team = Team.create!(
    name: Faker::Sports::Basketball.team,
    city: Faker::Address.city,
    stadium: Faker::Games::Pokemon.location
  )

  Coach.create!(
    name: Faker::Name.name,
    experience: rand(1..20),
    specialty: ["Offense", "Defense", "Strategy"].sample,
    team: team
  )

  5.times do
    player = Player.create!(
      name: Faker::Name.name,
      position: ["PG", "SG", "SF", "PF", "C"].sample,
      age: rand(20..35),
      number: rand(0..99),
      nationality: Faker::Nation.nationality,
      team: team
    )

    Contract.create!(
      player: player,
      team: team,
      salary: rand(5_000_000..40_000_000),
      years: rand(1..5),
      signed_on: Faker::Date.backward(days: 1000)
    )
  end
end

puts "Seeding games..."

teams = Team.all

30.times do
  home_team, away_team = teams.sample(2)

  Game.create!(
    date: Faker::Date.between(from: 2.years.ago, to: Date.today),
    location: Faker::Address.city,
    home_team: home_team,
    away_team: away_team
  )
end

puts "Seeding stat lines..."

players = Player.all
games = Game.all

100.times do
  StatLine.create!(
    player: players.sample,
    game: games.sample,
    points: rand(0..50),
    assists: rand(0..15),
    rebounds: rand(0..20)
  )
end

puts "✅ Done seeding!"



