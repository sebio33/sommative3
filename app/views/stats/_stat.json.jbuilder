json.extract! stat, :id, :points, :assists, :rebounds, :player_id, :game_id, :created_at, :updated_at
json.url stat_url(stat, format: :json)
