class HealthBar
  attr_reader :unit
  attr_reader :in_rect, :out_rect



  GREEN = '#35C227'
  YELLOW = '#E8D70E'
  RED = '#E80E0E'



  # Init
  
  def initialize(unit)
    @unit = unit
    
    @in_rect = Rectangle.new(
      x: sx + tsize * 0.85,
      y: sy + (tsize - height) * 0.5,
      width: width,
      height: height,
      color: GREEN,
      z: 155
    )

    @out_rect = Rectangle.new(
      x: sx + tsize * 0.85,
      y: sy + (tsize - height) * 0.5,
      width: width,
      height: height,
      color: '#616161',
      stroke_width: 2,
      stroke_color: 'black',
      z: 150
    )
  end



  # Update
  
  def update
    in_rect.height = height * health_ratio
    in_rect.y = out_rect.y + height - in_rect.height

    in_rect.color = color
  end

  def health_ratio
    health.to_f / max_health
  end

  def health
    unit.health
  end

  def max_health
    unit.max_health
  end

  def color
    return RED if health_ratio <= 0.34
    return YELLOW if health_ratio <= 0.67
    
    GREEN
  end



  # Parts
   
  def parts
    [in_rect, out_rect]
  end

  def remove
    parts.each(&:remove)
  end



  # Size
  
  def width
    tsize * 0.1
  end

  def height
    tsize * 0.7
  end



  # Square
  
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