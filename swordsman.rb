class Swordsman < Unit
  attr_reader :circle



  HEALTH = 5
  DAMAGE = 2
  MOVE_POINTS = 1
  COST = 25

  SWORD_COLOR = '#90D6DE'
  
  
  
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
    
    @sword = Triangle.new(
      x1: sx + tsize * 0.5,
      y1: sy + tsize * 0.4,
      x2: sx + tsize * 0.4,
      y2: sy + tsize * 0.65,
      x3: sx + tsize * 0.6,
      y3: sy + tsize * 0.65,
      color: SWORD_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 105
    )
  end



  # Parts
  
  def parts
    [circle, @sword]
  end
end