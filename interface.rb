class Interface
  attr_reader :game, :turn_text

  
  
  # Init
  
  def initialize(game)
    @game = game

    @turn_text = Text.new(
      "",
      x: 700,
      y: 20,
      size: 28,
      color: 'black',
      z: 100
    )

    add_button(80, "End turn") do
      end_turn
    end

    add_button(150, "Make Warrior") do
      sb = selected_base
      next unless sb&.human_player? && sb.can_make_warrior?
      sb.make_warrior
    end

    add_button(220, "Make Worker") do
      sb = selected_base
      next unless sb&.human_player? && sb.can_make_worker?
      sb.make_worker
    end

    add_button(290, "Make Swordsman") do
      sb = selected_base
      next unless sb&.human_player? && sb.can_make_swordsman?
      sb.make_swordsman
    end

    add_button(360, "Research Swords") do
      sb = selected_base
      next unless sb&.human_player? && sb.can_research_swords?
      sb.research_swords
    end
  end



  # Selected base
  
  def selected_base
    su = selected_unit

    su if su.class == Base
  end



  # Add button

  def add_button(y, label, &block)
    Button.new(
      x: 700,
      y: y,
      width: 300,
      height: 50,
      label: label,
      color: '#BDC91E',
      label_color: 'black',
      label_size: 28,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    ) do |e|
      next if anims.any?
      next unless e.button?(:left)
      
      yield
      update
    end 
  end



  # Update
  
  def update
    turn_text.content = "Turn: #{turn}   |   Gold: #{gold} (+#{income})"
  end



  # Game
  
  def selected_unit
    game.selected_unit
  end
  
  def turn
    game.turn
  end

  def human_player
    game.human_player
  end

  def gold
    human_player.gold
  end

  def income
    human_player.income
  end

  def end_turn
    game.end_turn
  end

  def anims
    game.anims
  end
end