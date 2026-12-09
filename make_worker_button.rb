class MakeWorkerButton < GameButton
  def action
    selected_base.make_worker
  end

  def enabled?
    sb = selected_base
    
    sb&.human_player? && sb.can_make_worker?
  end

  def cost
    Worker::COST
  end
end