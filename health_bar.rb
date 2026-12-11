class HealthBar
  attr_reader :unit
  attr_reader :in_rect, :out_rect

  attr_accessor :visible_health



  OUT_RECT_COLOR = '#616161'
  
  GREEN = '#35C227'
  YELLOW = '#E8D70E'
  RED = '#E80E0E'



  # Init
  
  def initialize(unit)
    @unit = unit
    
    @in_rect = Rectangle.new(
      width: width - 2,
      height: height  - 2,
      color: GREEN,
      z: 155
    )

    @out_rect = Rectangle.new(
      width: width,
      height: height,
      color: OUT_RECT_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 150
    )

    @visible_health = max_health

    update_position
  end



  # Update
  
  def update_bar
    in_rect.height = [height * visible_health_ratio - 2, 0].max
    in_rect.y = in_rect_y
    in_rect.color = color
  end

  def update_position
    out_rect.x = x
    out_rect.y = y
    
    in_rect.x = x + 1
    in_rect.y = in_rect_y
  end

  def color
    return RED if visible_health_ratio <= 0.34
    return YELLOW if visible_health_ratio <= 0.67
    
    GREEN
  end



  # Health

  def max_health
    unit.max_health
  end

  def visible_health_ratio
    visible_health.to_f / max_health
  end



  # Parts
   
  def parts
    [in_rect, out_rect]
  end

  def remove
    parts.each(&:remove)
  end



  # Coords
  
  def x
    sx + tsize * 0.85
  end

  def y
    sy + (tsize - height) * 0.5
  end

  def in_rect_y
    out_rect.y + height - in_rect.height - 1
  end



  # Size
  
  def width
    tsize * 0.1
  end

  def height
    tsize * 0.7
  end



  # Tile square
  
  def sx
    unit.sx
  end

  def sy
    unit.sy
  end

  def tsize
    unit.tsize
  end
end