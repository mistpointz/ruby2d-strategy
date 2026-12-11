class AiTurn
  attr_reader :player



  # Init
  
  def initialize(player)
    @player = player
  end



  # Run
  
  def run
    if own_base
      base_attack
      base_produce
    end
    
    own_units.each do |ou|
      attack_randomly(ou)
      move_to_nearest_fog_tile(ou)
      move_randomly(ou)
    end
  end



  # Base
  
  def base_attack
    attack_randomly(own_base)
  end
  
  def base_produce
    
    own_base.make_warrior if own_base.can_make_warrior?
  end
  


  # Move
  
  def move_to_nearest_fog_tile(unit)
    nft = nearest_fog_tile(unit)
    return unless nft
    
    mt = unit.move_tiles.shuffle.min_by { |mt| mt.dist(nft) }
    unit.move(mt) if mt
  end

  def move_randomly(unit)
    mt = unit.move_tiles.sample
    unit.move(mt) if mt
  end



  # Attack
  
  def attack_randomly(unit)
    target = unit.targets.sample
    unit.attack(target) if target
  end



  # Nearest

  def nearest_fog_tile(unit)
    fogged_tiles.shuffle.min_by { |ft| unit.dist(ft) }
  end



  # Own units
  
  def own_units
    player.own_units
  end

  def own_base
    player.own_base
  end



  # Fogged
  
  def fogged_tiles
    player.fogged_tiles
  end
end