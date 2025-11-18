class Match < ApplicationRecord
  belongs_to :player_a, class_name: "Player"
  belongs_to :player_b, class_name: "Player"
  belongs_to :winner, class_name: "Player"

  validate :players_cannot_be_same

  after_commit :update_player_records, on: [:create, :destroy]

  private

  def players_cannot_be_same
    errors.add(:player_b_id, "can't be the same as Player A") if player_a_id == player_b_id
  end

  def update_player_records
    loser = (winner == player_a) ? player_b : player_a
    return unless winner && loser
    if destroyed?
      winner.decrement!(:wins)
      loser.decrement!(:losses)
    else
      winner.record_win
      loser.record_loss
    end
  end
end
