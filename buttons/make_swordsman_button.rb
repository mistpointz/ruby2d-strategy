class MakeSwordsmanButton < GameButton
  def action
    selected_base.make_swordsman
  end

  def enabled?
    sb = selected_base
    
    sb&.human_player? && sb.can_make_swordsman?
  end

  def cost
    Swordsman::COST
  end
end