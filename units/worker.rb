class Worker < Unit
  attr_reader :circle, :hammer_top, :hammer_bottom



  HEALTH = 3
  DAMAGE = 0
  MOVE_POINTS = 1
  COST = 15

  HAMMER_COLOR = 'black'
  
  
  
  # Init
  
  def init_parts
    init_circle
    
    @hammer_top = Rectangle.new(
      width: tsize * 0.2,
      height: tsize * 0.1,
      color: HAMMER_COLOR,
      z: 105
    )

    @hammer_bottom = Rectangle.new(
      width: tsize * 0.1,
      height: tsize * 0.25,
      color: HAMMER_COLOR,
      z: 105
    )
  end



  # Coords
  
  def hammer_top_x
    sx + tsize * 0.4
  end

  def hammer_top_y
    sy + tsize * 0.4
  end

  def hammer_bottom_x
    sx + tsize * 0.45
  end

  def hammer_bottom_y
    sy + tsize * 0.4
  end



  # Update
  
  def update_position
    circle.x = cx
    circle.y = cy

    hammer_top.x = hammer_top_x
    hammer_top.y = hammer_top_y

    hammer_bottom.x = hammer_bottom_x
    hammer_bottom.y = hammer_bottom_y
  end



  # Gold
  
  def gold?
    tile.gold?
  end

  def idle?
    !tile.gold?
  end



  # Parts
  
  def parts
    [circle, hammer_top, hammer_bottom]
  end
end