class ResearchSwordsButton < GameButton
  def action
    selected_base.research_swords
  end

  def enabled?
    sb = selected_base
    
    sb&.human_player? && sb.can_research_swords?
  end

  def cost
    Base::RESEARCH_SWORDS_COST
  end



  # Update
  
  def update
    super

    button.label = "-- Swords researched --" if swords_researched?
  end
end