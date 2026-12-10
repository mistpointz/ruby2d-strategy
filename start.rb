require 'ruby2d'

require_relative 'game'
require_relative 'player'
require_relative 'map'
require_relative 'interface'
require_relative 'tile'
require_relative 'anim_move'
require_relative 'anim_attack'
require_relative 'health_bar'

require_relative 'unit'
require_relative 'warrior'
require_relative 'base'
require_relative 'worker'
require_relative 'swordsman'

require_relative 'game_button'
require_relative 'end_turn_button'
require_relative 'make_warrior_button'
require_relative 'make_worker_button'
require_relative 'make_swordsman_button'
require_relative 'research_swords_button'

require_relative 'ai_controller'



# Set

set title: "Game",
    background: '#C4C4C4',
    width: 1100,
    height: 700



# Game

game = Game.new
human_player = game.human_player

map = game.map
tiles = map.tiles

interface = game.interface
interface.update

anims = game.anims



# Mouse

on :mouse_down do |e|
  next if anims.any?
  
  units = human_player.visible_units

  tile = tiles.find { |t| t.clicked?(e) }
  unit = units.find { |u| u.clicked?(e) }
  
  if unit
    unit.click(e)
  elsif tile
    tile.click(e)
  end

  interface.update
end



# Key

on :key_down do |e|
  next if anims.any?
  
  if e.key == 'return'
    game.end_turn
    
    interface.update
  end
end



# Update

tick = 0

update do
  anim = anims.first
  next unless anim

  anim.run(tick)

  if anim.finished?
    anims.shift
    tick = 0
  else
    tick += 1
  end
end



# Show

show
