class GameButton
  attr_reader :button, :interface



  ENABLED_COLOR = '#BDC91E'
  DISABLED_COLOR = '#696969'



  # Init
  
  def initialize(interface, y)
    @interface = interface
    
    @button = Button.new(
      x: 650,
      y: y,
      width: 350,
      height: 50,
      label: label,
      label_color: 'black',
      label_size: 28,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    ) do |e|
      next if anims.any?
      next unless e.button?(:left)
      next unless enabled?
      
      action
      interface.update
    end 
  end



  # Label
  
  def label
    "#{action_name} (#{cost})"
  end

  def action_name
    self.class.name.split(/(?=[A-Z])/)[..-2].join(' ')
  end



  # Game
  
  def game
    interface.game
  end

  def human_player
    game.human_player
  end

  def anims
    game.anims
  end

  def selected_unit
    game.selected_unit
  end

  def selected_base
    su = selected_unit

    su if su&.base?
  end

  def swords_researched?
    human_player.own_base&.swords_researched?
  end



  # Update
  
  def update
    button.color = enabled? ? ENABLED_COLOR : DISABLED_COLOR
  end
end