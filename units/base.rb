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



  # Make warrior
  
  def make_warrior
    Warrior.new(player, adj_free_tiles.sample)

    player.gold -= Warrior::COST
  end

  def can_make_warrior?
    gold >= Warrior::COST && adj_free_tiles.any?
  end



  # Make worker
  
  def make_worker
    Worker.new(player, adj_free_tiles.sample)

    player.gold -= Worker::COST
  end

  def can_make_worker?
    gold >= Worker::COST && adj_free_tiles.any?
  end



  # Make swordsman
  
  def make_swordsman
    Swordsman.new(player, adj_free_tiles.sample)

    player.gold -= Swordsman::COST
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