class Game
  attr_reader :players, :map, :interface, :anims, :turn

  
  
  # Init
  
  def initialize
    @players = []
    players << Player.new(self, '#B50B0B')
    players << Player.new(self, '#1E21C9')
    players << Player.new(self, '#20B013')
    players << Player.new(self, '#B5B1AC')

    @map = Map.new(self)
    @interface = Interface.new(self)

    @anims = []

    @turn = 1
  end



  # Players
   
  def human_player
    players.first
  end

  def ai_players
    players[1..]
  end

  def normal_players
    players[..-2]
  end

  def gray_player
    players.last
  end



  # Map
  
  def highlight_move_tiles
    map.highlight_move_tiles
  end



  # Units

  def units
    map.units
  end

  def selected_unit
    map.selected_unit
  end



  # End turn

  def end_turn
    ai_players.each(&:make_ai_move)
    
    @turn += 1

    players.each(&:increase_gold)

    units.each(&:restore_move_points)
    highlight_move_tiles
  end
end