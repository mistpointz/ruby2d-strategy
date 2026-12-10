class Tile
  attr_reader :map, :x, :y, :visible
  attr_reader :square, :fog_square
  
  attr_accessor :unit
   
  
  
  SIZE = 80
  
  GRASS_COLOR = '#8B9970'
  GRASS_COLOR_HIGHLIGHT = '#BCCF97'

  GOLD_COLOR = '#9FA148'
  GOLD_COLOR_HIGHLIGHT = '#CCCF5D'

  FOG_COLOR = ['#F0F0F0', '#F0F0F0', '#575757', '#575757']



  # Init
  
  def initialize(map, x, y)
    @map = map
    @x = x
    @y = y

    @visible = []
    
    @square = Square.new(
      x: x * SIZE,
      y: y * SIZE,
      size: SIZE,
      color: GRASS_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 50
    )

    @fog_square = Square.new(
      x: x * SIZE,
      y: y * SIZE,
      size: SIZE,
      color: FOG_COLOR,
      stroke_width: 2,
      stroke_color: 'black',
      z: 500
    )
  end



  # Game
  
  def game
    map.game
  end
  
  def human_player
    game.human_player
  end
  
  def tiles
    map.tiles
  end

  def units
    map.units
  end



  # Tiles
  
  def dist(obj)
    (x - obj.x).abs + (y - obj.y).abs
  end

  def adj?(obj)
    dist(obj) == 1
  end

  def adj_tiles
    tiles.select { |t| adj?(t) }
  end

  def adj_free_tiles
    tiles.select { |t| adj?(t) && t.free? }
  end



  # Units
  
  def adj_units
    units.select { |u| adj?(u) }
  end



  # Free
  
  def free?
    !unit
  end



  # Visible
  
  def visible?(player)
    visible.include?(player)
  end

  def fogged?(player)
    !visible?(player)
  end
  
  def make_visible(player)
    return if visible?(player)

    visible << player

    if player == human_player
      fog_square.remove
    end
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