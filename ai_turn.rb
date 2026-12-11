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

    move_fighters
    move_workers
  end

  def move_fighters
    own_fighters.shuffle.each do |of|
      attack_most_damaged(of)
      move_to_nearest_fog_tile(of)
      move_randomly(of)
    end
  end

  def move_workers
    own_workers.shuffle.each do |ow|
      next if ow.gold? && safe?(ow)

      move_to_nearest_fog_tile(ow)
      move_randomly(ow)
    end
  end



  # Base

  def base_attack
    attack_most_damaged(own_base)
  end

  def base_produce
    if rand < 0.5
      own_base.make_warrior if own_base.can_make_warrior?
    else
      own_base.make_worker if own_base.can_make_worker?
    end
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

  def attack_most_damaged(unit)
    target = unit.targets.shuffle.min_by(&:health)
    unit.attack(target) if target
  end



  # Safe

  def safe?(unit)
    unit.adj_enemy_fighters.none?
  end



  # Nearest

  def nearest_fog_tile(unit)
    fogged_tiles.shuffle.min_by { |ft| unit.dist(ft) }
  end



  # Own units

  def own_units
    player.own_units
  end

  def own_fighters
    player.own_fighters
  end

  def own_workers
    player.own_workers
  end

  def own_base
    player.own_base
  end



  # Fogged

  def fogged_tiles
    player.fogged_tiles
  end
end