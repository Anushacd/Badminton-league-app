class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:player_a, :player_b, :winner).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.all
  end

  def create
    @match = Match.new(match_params)
    if @match.save
      redirect_to matches_path, notice: "Match recorded!"
    else
      @players = Player.all
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @match = Match.includes(:player_a, :player_b, :winner).find(params[:id])
    @match.destroy
    redirect_to matches_path, notice: "Player removed!"
  end

  private

  def match_params
    params.require(:match).permit(:player_a_id, :player_b_id, :winner_id)
  end
end
