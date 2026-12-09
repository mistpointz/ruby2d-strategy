class Worker < Unit
  attr_reader :circle



  HEALTH = 3
  DAMAGE = 0
  MOVE_POINTS = 1
  COST = 15
  
  
  
  # Init
  
  def init_parts
    @circle = Circle.new(
      x: tile.cx,
      y: tile.cy,
      radius: tile.size * 0.25,
      color: player.color,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    )
    
    @hammer_top = Rectangle.new(
      x: sx + tsize * 0.4,
      y: sy + tsize * 0.4,
      width: tsize * 0.2,
      height: tsize * 0.1,
      color: 'black',
      z: 105
    )

    @hammer_bottom = Rectangle.new(
      x: sx + tsize * 0.45,
      y: sy + tsize * 0.4,
      width: tsize * 0.1,
      height: tsize * 0.25,
      color: 'black',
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