class Tile
  attr_reader :map, :x, :y
  attr_reader :square
  
  attr_accessor :unit
   
  
  
  SIZE = 80
  
  GRASS_COLOR = '#8B9970'
  GRASS_COLOR_HIGHLIGHT = '#BCCF97'

  GOLD_COLOR = '#9FA148'
  GOLD_COLOR_HIGHLIGHT = '#CCCF5D'



  # Init
  
  def initialize(map, x, y)
    @map = map
    @x = x
    @y = y
    
    @square = Square.new(
      x: x * SIZE,
      y: y * SIZE,
      size: SIZE,
      color: GRASS_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 50
    )
  end



  # Game
  
  def tiles
    map.tiles
  end



  # Tiles
  
  def dist(obj)
    (x - obj.x).abs + (y - obj.y).abs
  end

  def adj?(obj)
    dist(obj) == 1
  end

  def adj_free_tiles
    tiles.select { |t| adj?(t) && t.free? }
  end



  # Free
  
  def free?
    !unit
  end



  # Gold
   
  def gold?
    @gold
  end
   
  def make_gold
    @gold = true

    square.color = GOLD_COLOR
  end



  # Square
  
  def sx
    square.x
  end

  def sy
    square.y
  end

  def size
    square.size
  end



  # Square center
  
  def cx
    sx + size * 0.5
  end

  def cy
    sy + size * 0.5
  end



  # Clicked
  
  def clicked?(e)
    square.contains?(e.x, e.y)
  end

  def click(e)
    sw = selected_unit
    
    if e.button?(:left)
      deselect
    elsif e.button?(:right) && sw&.human_player? && sw.can_move?(self)
      sw.move(self)
    end
  end



  # Selected
  
  def selected_unit
    map.selected_unit
  end

  def deselect
    map.deselect
  end



  # Highlight
  
  def highlight
    square.color = gold? ? GOLD_COLOR_HIGHLIGHT : GRASS_COLOR_HIGHLIGHT
  end

  def remove_highlight
    square.color = gold? ? GOLD_COLOR : GRASS_COLOR
  end
end