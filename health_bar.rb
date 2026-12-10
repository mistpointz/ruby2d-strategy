class HealthBar
  attr_reader :unit
  attr_reader :in_rect, :out_rect



  OUT_RECT_COLOR = '#616161'
  
  GREEN = '#35C227'
  YELLOW = '#E8D70E'
  RED = '#E80E0E'



  # Init
  
  def initialize(unit)
    @unit = unit
    
    @in_rect = Rectangle.new(
      x: x + 1,
      y: y + 1,
      width: width - 2,
      height: height  - 2,
      color: GREEN,
      z: 155
    )

    @out_rect = Rectangle.new(
      x: x,
      y: y,
      width: width,
      height: height,
      color: OUT_RECT_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 150
    )
  end



  # Update
  
  def update
    in_rect.height = [height * health_ratio - 2, 0].max
    in_rect.y = out_rect.y + height - in_rect.height - 1

    in_rect.color = color
  end

  def color
    return RED if health_ratio <= 0.34
    return YELLOW if health_ratio <= 0.67
    
    GREEN
  end



  # Health
  
  def health
    unit.health
  end

  def max_health
    unit.max_health
  end

  def health_ratio
    health.to_f / max_health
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