class Player < ApplicationRecord
  has_many :won_matches, class_name: "Match", foreign_key: "winner_id", dependent: :destroy

  validates :name, presence: true, uniqueness: true

  def record_win
    increment!(:wins)
  end

  def record_loss
    increment!(:losses)
  end
end
