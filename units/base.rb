class Base < Unit
  attr_reader :square



  HEALTH = 10
  DAMAGE = 1
  MOVE_POINTS = 1

  INCOME = 3

  RESEARCH_SWORDS_COST = 30



  # Init

  def init_parts
    @square = Square.new(
      size: size,
      color: player.color,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    )
  end

  def size
    tsize * 0.6
  end



  # Update

  def update_position
    square.x = sx + (tsize - size) * 0.5
    square.y = sy + (tsize - size) * 0.5
  end



  # Move

  def can_move?(dt)
    false
  end



  # Make

  def make_unit(class_name)
    spawn_tile = adj_free_tiles.sample
    unit = class_name.new(player, spawn_tile)

    player.gold -= class_name::COST

    if human_visible? || spawn_tile.human_visible?
      unit.tile = tile
      unit.update_position
      unit.health_bar.update_position
      unit.tile = spawn_tile

      if human_player?
        unit.ready_circle.x = cx
        unit.ready_circle.y = cy
      end

      anims << AnimMove.new(unit, spawn_tile)
    end
  end

  def make_warrior
    make_unit(Warrior)
  end

  def make_worker
    make_unit(Worker)
  end

  def make_swordsman
    make_unit(Swordsman)
  end



  # Can make

  def can_make_warrior?
    gold >= Warrior::COST && adj_free_tiles.any?
  end

  def can_make_worker?
    gold >= Worker::COST && adj_free_tiles.any?
  end

  def can_make_swordsman?
    swords_researched? && gold >= Swordsman::COST && adj_free_tiles.any?
  end



  # Research swords

  def research_swords
    @swords_researched = true

    player.gold -= RESEARCH_SWORDS_COST
  end

  def can_research_swords?
    !swords_researched? && gold >= RESEARCH_SWORDS_COST
  end

  def swords_researched?
    @swords_researched
  end



  # Parts

  def parts
    [square]
  end
end