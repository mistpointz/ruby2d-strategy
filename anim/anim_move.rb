class AnimMove
  attr_reader :unit, :dt
  attr_reader :moved_parts



  SPEED = 5



  # Init

  def initialize(unit, dt)
    @unit = unit
    @dt = dt

    @moved_parts = [*parts, *health_bar.parts]
    moved_parts << select_circle if selected?
    moved_parts << ready_circle if human_player?
  end



  # Run

  def run(tick)
    if circle.x < dt.cx
      moved_parts.each { |part| move_right(part) }
    elsif circle.x > dt.cx
      moved_parts.each { |part| move_left(part) }
    elsif circle.y < dt.cy
      moved_parts.each { |part| move_down(part) }
    elsif circle.y > dt.cy
      moved_parts.each { |part| move_up(part) }
    else
      @finished = true

      if human_player?
        dt.adj_tiles.each(&:remove_fog)
      end
    end
  end



  # Move

  def move_left(part)
    if part.is_a?(Triangle)
      part.x1 -= SPEED
      part.x2 -= SPEED
      part.x3 -= SPEED
    else
      part.x -= SPEED
    end
  end

  def move_right(part)
    if part.is_a?(Triangle)
      part.x1 += SPEED
      part.x2 += SPEED
      part.x3 += SPEED
    else
      part.x += SPEED
    end
  end

  def move_up(part)
    if part.is_a?(Triangle)
      part.y1 -= SPEED
      part.y2 -= SPEED
      part.y3 -= SPEED
    else
      part.y -= SPEED
    end
  end

  def move_down(part)
    if part.is_a?(Triangle)
      part.y1 += SPEED
      part.y2 += SPEED
      part.y3 += SPEED
    else
      part.y += SPEED
    end
  end



  # Finished

  def finished?
    @finished
  end



  # Unit

  def human_player?
    unit.human_player?
  end

  def selected?
    unit.selected?
  end

  def circle
    unit.circle
  end

  def ready_circle
    unit.ready_circle
  end

  def health_bar
    unit.health_bar
  end

  def parts
    unit.parts
  end



  # Game

  def map
    unit.map
  end

  def select_circle
    map.select_circle
  end
end