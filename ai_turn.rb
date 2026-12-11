class AiTurn
  attr_reader :player



  # Init

  def initialize(player)
    @player = player
  end



  # Game

  def game
    player.game
  end

  def map
    game.map
  end

  def tiles
    map.tiles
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
      next if of.move_points == 0

      nve = nearest_obj(of, visible_enemies)
      nft = nearest_obj(of, fogged_tiles)
      st = tiles.sample

      dt = nve || nft || st
      move_to_obj(of, dt)
    end
  end

  def move_workers
    own_workers.shuffle.each do |ow|
      next if ow.gold? && safe?(ow)

      nvfgt = nearest_obj(ow, visible_free_gold_tiles)
      nft = nearest_obj(ow, fogged_tiles)
      st = tiles.sample

      dt = nvfgt || nft || st
      move_to_obj(ow, dt)
    end
  end



  # Base

  def base_attack
    attack_most_damaged(own_base)
  end

  def base_produce
    if own_base.can_make_swordsman?
      own_base.make_swordsman
    end

    if own_base.can_make_warrior? && should_make_warrior?
       own_base.make_warrior
    end

    if own_base.can_make_worker? && should_make_worker?
       own_base.make_worker
    end

    if own_base.can_research_swords?
      own_base.research_swords
    end
  end



  # Move

  def move_to_obj(unit, obj)
    mt = unit.move_tiles.shuffle.min_by { |mt| mt.dist(obj) }
    unit.move(mt) if mt
  end



  # Attack

  def attack_most_damaged(unit)
    target = unit.targets.shuffle.min_by(&:health)
    unit.attack(target) if target
  end



  # Should make

  def should_make_warrior?
    nve = nearest_obj(own_base, visible_enemies)
    nof = nearest_obj(own_base, own_fighters - [own_base])

    return true unless nof
    return false unless nve

    own_base.dist(nve) <= own_base.dist(nof)
  end

  def should_make_worker?
    own_idle_workers.count < appealing_gold_tiles.count
  end



  # Safe

  def safe?(unit)
    unit.adj_enemy_fighters.none?
  end



  # Nearest

  def nearest_obj(from_obj, objs)
    objs.shuffle.min_by { |obj| from_obj.dist(obj) }
  end



  # Tiles

  def visible_free_gold_tiles
    visible_tiles.select { |vt| vt.free? && vt.gold? }
  end

  def appealing_gold_tiles
    visible_free_gold_tiles.select do |vfgt|
      nve = nearest_obj(vfgt, visible_enemies)
      next true unless nve

      vfgt.dist(own_base) <= vfgt.dist(nve)
    end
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

  def own_idle_workers
    player.own_idle_workers
  end

  def own_base
    player.own_base
  end



  # Visible

  def visible_tiles
    player.visible_tiles
  end

  def visible_enemies
    player.visible_enemies
  end

  def fogged_tiles
    player.fogged_tiles
  end
end