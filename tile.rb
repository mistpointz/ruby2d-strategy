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

    init_square
    init_fog_square
  end

  def init_square
    @square = build_square(GRASS_COLOR, 50)
  end

  def init_fog_square
    @fog_square = build_square(FOG_COLOR, 500)    
  end

  def build_square(color, z)
    Square.new(
      x: x * SIZE,
      y: y * SIZE,
      size: SIZE,
      color: color,
      stroke_width: 2,
      stroke_color: 'black',
      z: z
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



  # Adj tiles

  def adj_tiles
    tiles.select { |t| adj?(t) }
  end

  def adj_free_tiles
    adj_tiles.select(&:free?)
  end



  # Units
  
  def free?
    !unit
  end
  
  def adj_units
    units.select { |u| adj?(u) }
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

  def human_visible?
    visible?(human_player)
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
    su = selected_unit
    
    if e.button?(:left)
      deselect
    elsif e.button?(:right) && su&.human_player? && su.can_move?(self)
      su.move(self)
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