class NewAiController
  attr_reader :player



  # Init

  def initialize(player)
    @player = player
  end



  # Move

  def make_move
    manage_base
    manage_units
  end



  # Base

  def manage_base
    return unless base

    if under_attack?
      build_defender
    elsif need_worker?
      base.make_worker if base.can_make_worker?
    elsif !base.swords_researched?
      base.research_swords if base.can_research_swords?
    else
      base.make_swordsman if base.can_make_swordsman?
    end
  end

  def under_attack?
    base.adj_enemies.any?
  end

  def build_defender
    if base.can_make_swordsman?
      base.make_swordsman
    elsif base.can_make_warrior?
      base.make_warrior
    end
  end

  def need_worker?
    own_workers.count < 2 && visible_free_gold_tiles.any?
  end



  # Units

  def manage_units
    base_attack

    own_units.each do |unit|
      next if unit.base?

      if unit.worker?
        move_worker(unit)
      else
        move_fighter(unit)
      end
    end
  end

  def base_attack
    return unless base

    target = best_target_for(base)
    base.attack(target) if target
  end

  def move_fighter(fighter)
    target = best_target_for(fighter)
    
    if target
      fighter.attack(target)
      return
    end

    goal = fighter_goal(fighter)
    step_towards(fighter, goal)
  end

  def fighter_goal(fighter)
    return base.tile if base && under_attack?

    enemy_target = nearest_enemy(fighter)
    return enemy_target.tile if enemy_target

    nearest_tile(fighter, fogged_tiles)
  end



  # Best target

  def best_target_for(attacker)
    attacker.targets.min_by { |target| target_priority(attacker, target) }
  end

  def target_priority(attacker, target)
    [
      target.base? ? 0 : 1,
      target.health <= attacker.damage ? 0 : 1,
      -target.damage,
      target.health
    ]
  end



  # Move worker
  
  def move_worker(worker)
    smt = safe_move_tiles(worker).sample
    
    if worker_in_danger?(worker) && smt
      worker.move(smt)
      
      return
    end

    return if worker.gold?

    goal = nearest_tile(worker, visible_free_gold_tiles) ||
           nearest_tile(worker, fogged_tiles)

    step_towards(worker, goal)
  end

  def worker_in_danger?(worker)
    worker.adj_enemy_fighters.any?
  end

  

  # Safe
  
  def safe?(tile)
    visible_enemy_fighters.none? { |vef| vef.adj?(tile) }
  end
  
  def safe_move_tiles(unit)
    unit.move_tiles.select { |mt| safe?(mt) }
  end



  # Navigation (BFS — поиск пути в обход препятствий)

  def step_towards(unit, goal_tile)
    return unless goal_tile && unit.move_tiles.any?

    next_step = find_next_step(unit.tile, goal_tile)
    
    if next_step && unit.can_move?(next_step)
      unit.move(next_step)
    else
      best_tile = unit.move_tiles.min_by { |t| t.dist(goal_tile) }
      unit.move(best_tile) if best_tile.dist(goal_tile) < unit.dist(goal_tile)
    end
  end

  def find_next_step(start_tile, goal_tile)
    queue = [[start_tile, nil]]
    visited = { start_tile => true }

    while queue.any?
      current, first_step = queue.shift
      return first_step if current == goal_tile

      current.adj_tiles.each do |at|
        next if visited[at]
        next unless at.free? || at == goal_tile

        visited[at] = true
        queue << [at, first_step || at]
      end
    end

    nil
  end

  

  # Nearest

  def nearest_tile(unit, sub_tiles)
    sub_tiles.min_by { |t| unit.dist(t) }
  end
  
  def nearest_enemy(fighter)
    visible_enemies.min_by { |enemy| fighter.dist(enemy) }
  end



  # Tiles

  def visible_free_gold_tiles
    visible_tiles.select { |vt| vt.gold? && vt.free? }
  end



  # Own units
  
  def own_units
    player.own_units
  end

  def own_workers
    player.own_workers
  end

  def base
    player.own_base
  end

  

  # Visible

  def visible_tiles
    player.visible_tiles
  end

  def visible_enemies
    player.visible_enemies
  end

  def visible_enemy_fighters
    player.visible_enemy_fighters
  end

  def fogged_tiles
    player.fogged_tiles
  end
end
