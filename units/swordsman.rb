class Swordsman < Unit
  attr_reader :circle, :sword



  HEALTH = 5
  DAMAGE = 2
  MOVE_POINTS = 1
  COST = 25

  SWORD_COLOR = '#90D6DE'
  
  
  
  # Init
  
  def init_parts
    init_circle
    
    @sword = Triangle.new(
      color: SWORD_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 105
    )
  end



  # Update
  
  def update_position
    circle.x = cx
    circle.y = cy

    sword.x1 = sx + tsize * 0.5
    sword.y1 = sy + tsize * 0.4
    sword.x2 = sx + tsize * 0.4
    sword.y2 = sy + tsize * 0.65
    sword.x3 = sx + tsize * 0.6
    sword.y3 = sy + tsize * 0.65
  end 



  # Parts
  
  def parts
    [circle, sword]
  end
end