class Map
  attr_reader :game, :tiles, :base_tiles
  attr_reader :selected_unit, :select_circle

  
  
  SIZE = 7
  MIN_BASE_DIST = 4
  MIN_GRAY_DIST = 3
  
  SELECT_COLOR = '#F0EC5B'
  SELECT_WIDTH = 5
  
  
  
  # Init
  
  def initialize(game)
    @game = game

    init_tiles
    init_gold_tiles
    spawn_normal_players
    spawn_gray_player
    init_select_circle
  end

  def init_tiles
    @tiles = []
    
    SIZE.times do |x|
      SIZE.times do |y|
        tiles << Tile.new(self, x, y)
      end
    end    
  end

  def init_gold_tiles
    count = (tiles.count * 0.25).round

    tiles.sample(count).each(&:make_gold)
  end

  def spawn_normal_players
    @base_tiles = []

    normal_players.each do |player|
      base_tile = free_tiles.select do |ft|
        base_tiles.all? { |bt| ft.dist(bt) >= MIN_BASE_DIST }
      end.sample

      base_tiles << base_tile
      
      Base.new(player, base_tile)   
      Warrior.new(player, base_tile.adj_free_tiles.sample)
    end
  end

  def spawn_gray_player
    count = normal_players.count

    count.times do
      tile = free_tiles.select do |ft|
        base_tiles.all? { |bt| ft.dist(bt) >= MIN_GRAY_DIST }
      end.sample

      Warrior.new(gray_player, tile)
    end
  end

  def init_select_circle
    @select_circle = Circle.new(
      radius: tsize * 0.4,
      visible: false,
      fill: false,
      stroke_width: SELECT_WIDTH,
      stroke_color: SELECT_COLOR,
      z: 100
    )    
  end



  # Game
  
  def players
    game.players
  end
  
  def human_player
    game.human_player
  end

  def normal_players
    game.normal_players
  end

  def gray_player
    game.gray_player
  end



  # Units
  
  def units
    tiles.map(&:unit).compact
  end



  # Tiles
  
  def free_tiles
    tiles.select(&:free?)
  end



  # Select
  
  def select(unit)
    @selected_unit = unit

    select_circle.show
    select_circle.x = unit.cx
    select_circle.y = unit.cy

    highlight_move_tiles
  end

  def deselect
    @selected_unit = nil

    select_circle.hide
    highlight_move_tiles
  end

  def highlight_move_tiles
    tiles.each(&:remove_highlight)
    
    sw = selected_unit   
    return unless sw&.human_player?

    sw.move_tiles.each(&:highlight)
  end



  # Tile size
  
  def tsize
    tiles.first.size
  end
end