class Game
  attr_reader :turn, :players, :map, :interface, :anims



  PLAYER_COLORS = %w[#B50B0B #1E21C9 #20B013 #B5B1AC]

  
  
  # Init
  
  def initialize
    @turn = 1

    @players = PLAYER_COLORS.map { |color| Player.new(self, color) }
    
    @map = Map.new(self)
    @interface = Interface.new(self)
    
    @anims = []
  end



  # Players

  def human_player
    players.first
  end

  def normal_players
    players[..-2]
  end

  def ai_normal_players
    normal_players[1..]
  end

  def gray_player
    players.last
  end



  # Map
  
  def update_highlight
    map.update_highlight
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
    NewAiController.new(human_player).make_move
    ai_normal_players.each { |pl| AiController.new(pl).make_move }
    gray_player.make_gray_move

    @turn += 1

    players.each(&:increase_gold)
    units.each(&:restore_move_points)
    update_highlight
  end

end