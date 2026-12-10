class Worker < Unit
  attr_reader :circle



  HEALTH = 3
  DAMAGE = 0
  MOVE_POINTS = 1
  COST = 15

  HAMMER_COLOR = 'black'
  
  
  
  # Init
  
  def init_parts
    init_circle
    
    @hammer_top = Rectangle.new(
      x: sx + tsize * 0.4,
      y: sy + tsize * 0.4,
      width: tsize * 0.2,
      height: tsize * 0.1,
      color: HAMMER_COLOR,
      z: 105
    )

    @hammer_bottom = Rectangle.new(
      x: sx + tsize * 0.45,
      y: sy + tsize * 0.4,
      width: tsize * 0.1,
      height: tsize * 0.25,
      color: HAMMER_COLOR,
      z: 105
    )
  end



  # Gold
  
  def gold?
    tile.gold?
  end



  # Parts
  
  def parts
    [circle, @hammer_top, @hammer_bottom]
  end
end