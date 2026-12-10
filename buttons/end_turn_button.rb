class EndTurnButton < GameButton
  def action
    game.end_turn
  end

  def enabled?
    true
  end

  def label
    "End Turn"
  end
end