class AnimAttack
  attr_reader :unit, :target, :target_tile
  attr_reader :line


  
  # Init
  
  def initialize(unit, target, target_tile)
    @unit = unit
    @target = target
    @target_tile = target_tile
  end



  # Run
  
  def run(tick)
    if tick == 0
      @line = Line.new(
        x1: unit.cx,
        y1: unit.cy,
        x2: target_tile.cx,
        y2: target_tile.cy,
        stroke_width: 8,
        color: color,
        z: 200
      )
    elsif tick == 20
      line.remove

      @finished = true

      target.health_bar.visible_health -= unit.damage
      target.health_bar.update_bar
      
      if target.health_bar.visible_health <= 0
        target.remove
        deselect if target.selected?
      end
    end
  end



  # Finished
  
  def finished?
    @finished
  end



  # Unit
  
  def player
    unit.player
  end

  def color
    player.color
  end



  # Game
   
  def map
    unit.map
  end
  
  def deselect
    map.deselect
  end
end