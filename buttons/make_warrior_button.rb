class MakeWarriorButton < GameButton
  def action
    selected_base.make_warrior
  end

  def enabled?
    sb = selected_base
    
    sb&.human_player? && sb.can_make_warrior?
  end

  def cost
    Warrior::COST
  end
end