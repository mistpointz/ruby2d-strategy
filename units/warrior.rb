class Warrior < Unit
  attr_reader :circle, :club



  HEALTH = 3
  DAMAGE = 1
  MOVE_POINTS = 1
  COST = 15

  CLUB_COLOR = '#784712'
  
  
  
  # Init
  
  def init_parts
    init_circle
    
    @club = Triangle.new(
      color: CLUB_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 105
    )
  end



  # Update
  
  def update_position
    circle.x = cx
    circle.y = cy

    club.x1 = sx + tsize * 0.5
    club.y1 = sy + tsize * 0.65
    club.x2 = sx + tsize * 0.4
    club.y2 = sy + tsize * 0.4
    club.x3 = sx + tsize * 0.6
    club.y3 = sy + tsize * 0.4
  end



  # Parts
  
  def parts
    [circle, club]
  end
end