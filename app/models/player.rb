class Player < ApplicationRecord
  belongs_to :team
  has_many :stat_lines
  has_many :contracts
end
