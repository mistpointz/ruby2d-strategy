class Player
  attr_reader :game, :color

  attr_accessor :gold



  # Init

  def initialize(game, color)
    @game = game
    @color = color

    @gold = 0
  end



  # Game
  
  def map
    game.map
  end
  
  def tiles
    map.tiles
  end
  
  def units
    game.units
  end



  # Own units
   
  def own?(unit)
    unit.player == self
  end

  def enemy?(unit)
    !own?(unit)
  end
  
  def own_units
    units.select { |u| own?(u) }
  end

  def own_fighters
    own_units.select(&:fighter?)
  end

  def own_base
    own_units.find(&:base?)
  end

  def own_workers
    own_units.select(&:worker?)
  end

  def own_idle_workers
    own_workers.select(&:idle?)
  end



  # Gold
  
  def increase_gold
    @gold += income
  end

  def income
    base_income + workers_income
  end

  def base_income
    own_base ? Base::INCOME : 0
  end

  def workers_income
    own_workers.count(&:gold?)
  end



  # Visible
  
  def visible_tiles
    tiles.select { |t| t.visible?(self) }
  end

  def visible_units
    visible_tiles.map(&:unit).compact
  end

  def visible_enemies
    visible_units.select { |u| enemy?(u) }
  end

  def visible_enemy_fighters
    visible_enemies.select(&:fighter?)
  end

  def fogged_tiles
    tiles.select { |t| t.fogged?(self) }
  end



  # Make Gray move
  
  def make_gray_move
    own_units.each do |unit|
      targ = unit.targets.sample
      unit.attack(targ) if targ
      
      mt = unit.move_tiles.sample
      unit.move(mt) if mt
    end
  end
end