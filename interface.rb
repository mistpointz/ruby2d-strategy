class Interface
  attr_reader :game, :turn_text, :buttons

  
  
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

    init_buttons
  end

  def init_buttons
    @buttons = []

    buttons << EndTurnButton.new(self, 80)
    buttons << MakeWarriorButton.new(self, 150)
    buttons << MakeWorkerButton.new(self, 220)
    buttons << MakeSwordsmanButton.new(self, 290)
    buttons << ResearchSwordsButton.new(self, 360)    
  end



  # Update
  
  def update
    turn_text.content = "Turn: #{turn}   |   Gold: #{gold} (+#{income})"
  
    buttons.each(&:update)
  end



  # Game
   
  def human_player
    game.human_player
  end

  def gold
    human_player.gold
  end

  def income
    human_player.income
  end
  
  def turn
    game.turn
  end
end