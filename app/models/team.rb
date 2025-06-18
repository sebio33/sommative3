class Team < ApplicationRecord
  has_many :players
  has_one :coach
  has_many :contracts
  has_many :games_as_home, class_name: "Game", foreign_key: "home_team_id"
  has_many :games_as_away, class_name: "Game", foreign_key: "away_team_id"
end
