class Unit
  attr_reader :player, :move_points, :health_bar, :ready_circle

  attr_accessor :tile, :health



  READY_COLOR = '#D4FEFF'



  # Init

  def initialize(player, tile)
    @player = player

    @tile = tile
    tile.unit = self

    @health = max_health
    @move_points = max_move_points

    @health_bar = HealthBar.new(self)

    init_parts
    update_position

    reveal_tiles

    if human_player?
      tile.remove_fog
      adj_tiles.each(&:remove_fog)

      init_ready_circle
    end
  end

  def init_circle
    @circle = Circle.new(
      radius: tsize * 0.28,
      color: player.color,
      stroke_width: 2,
      stroke_color: 'black',
      z: 100
    )
  end

  def init_ready_circle
    @ready_circle = Circle.new(
      x: cx,
      y: cy,
      radius: tsize * 0.35,
      color: READY_COLOR,
      z: 95
    )
  end



  # Game

  def game
    player.game
  end

  def human_player
    game.human_player
  end

  def map
    game.map
  end

  def tiles
    map.tiles
  end

  def units
    map.units
  end

  def anims
    game.anims
  end



  # Player

  def human_player?
    player == human_player
  end

  def enemy?(unit)
    player.enemy?(unit)
  end

  def gold
    player.gold
  end



  # Class

  def base?
    is_a?(Base)
  end

  def worker?
    is_a?(Worker)
  end

  def fighter?
    damage > 0
  end



  # Stats

  def max_health
    self.class::HEALTH
  end

  def damage
    self.class::DAMAGE
  end

  def max_move_points
    self.class::MOVE_POINTS
  end



  # Move

  def move(dt)
    move_tiles.each(&:remove_highlight)

    from_tile = tile
    tile.unit = nil
    @tile = dt
    tile.unit = self

    @move_points = 0
    ready_circle.hide if human_player?

    if from_tile.human_visible? || tile.human_visible?
      anims << AnimMove.new(self, tile)
    else
      update_position
      health_bar.update_position
    end

    reveal_tiles
  end

  def can_move?(dt)
    move_points > 0 && adj?(dt) && dt.free?
  end

  def move_tiles
    tiles.select { |t| can_move?(t) }
  end

  def restore_move_points
    @move_points = max_move_points
    ready_circle.show if human_player?
  end

  def reveal_tiles
    tile.make_visible(player)
    adj_tiles.each { |t| t.make_visible(player) }
  end



  # Attack

  def attack(target)
    move_tiles.each(&:remove_highlight)

    target.health = [target.health - damage, 0].max

    if target.dead?
      target.destroy
    end

    @move_points = 0
    ready_circle.hide if human_player?

    if human_visible? || target.tile.human_visible?
      anims << AnimAttack.new(self, target, target.tile)
    else
      target.health_bar.visible_health = target.health
      target.health_bar.update_bar
      target.remove if target.dead?
    end
  end

  def can_attack?(target)
    fighter? && move_points > 0 && adj?(target) && enemy?(target)
  end

  def targets
    units.select { |u| can_attack?(u) }
  end



  # Dead

  def dead?
    health == 0
  end

  def destroy
    tile.unit = nil
  end

  def remove
    parts.each(&:remove)
    health_bar.remove
    ready_circle.remove if human_player?
  end



  # Tile

  def x
    tile.x
  end

  def y
    tile.y
  end

  def dist(obj)
    tile.dist(obj)
  end

  def adj?(obj)
    tile.adj?(obj)
  end

  def adj_tiles
    tile.adj_tiles
  end

  def adj_free_tiles
    tile.adj_free_tiles
  end



  # Adj units

  def adj_units
    tile.adj_units
  end

  def adj_enemies
    adj_units.select { |u| enemy?(u) }
  end

  def adj_enemy_fighters
    adj_enemies.select(&:fighter?)
  end



  # Visible

  def human_visible?
    tile.human_visible?
  end



  # Select

  def select
    map.select(self)
  end

  def selected_unit
    map.selected_unit
  end

  def selected?
    selected_unit == self
  end



  # Clicked

  def clicked?(e)
    parts.any? { |part| part.contains?(e.x, e.y) }
  end

  def click(e)
    su = selected_unit

    if e.button?(:left)
      select
    elsif e.button?(:right) && su&.human_player? && su.can_attack?(self)
      su.attack(self)
    end
  end



  # Tile square

  def sx
    tile.sx
  end

  def sy
    tile.sy
  end

  def tsize
    tile.size
  end


  # Tile center

  def cx
    tile.cx
  end

  def cy
    tile.cy
  end
end