class ResearchSwordsButton < GameButton
  def action
    selected_base.research_swords

    button.label = "-- Swords researched --"
  end

  def enabled?
    sb = selected_base
    
    sb&.human_player? && sb.can_research_swords?
  end

  def cost
    Base::RESEARCH_SWORDS_COST
  end
end