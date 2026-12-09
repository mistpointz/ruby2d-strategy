class Warrior < Unit
  attr_reader :circle



  HEALTH = 3
  DAMAGE = 1
  MOVE_POINTS = 1
  COST = 15

  CLUB_COLOR = '#784712'
  
  
  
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
    
    @club = Triangle.new(
      x1: sx + tsize * 0.5,
      y1: sy + tsize * 0.65,
      x2: sx + tsize * 0.4,
      y2: sy + tsize * 0.4,
      x3: sx + tsize * 0.6,
      y3: sy + tsize * 0.4,
      color: CLUB_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    )
  end



  # Parts
  
  def parts
    [circle, @club]
  end
end