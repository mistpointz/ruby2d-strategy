require 'ruby2d'

require_relative 'game'
require_relative 'player'
require_relative 'map'
require_relative 'interface'
require_relative 'tile'
require_relative 'health_bar'

require_relative 'units/unit'
require_relative 'units/warrior'
require_relative 'units/base'
require_relative 'units/worker'
require_relative 'units/swordsman'

require_relative 'buttons/game_button'
require_relative 'buttons/end_turn_button'
require_relative 'buttons/make_warrior_button'
require_relative 'buttons/make_worker_button'
require_relative 'buttons/make_swordsman_button'
require_relative 'buttons/research_swords_button'

require_relative 'anim/anim_move'
require_relative 'anim/anim_attack'

require_relative 'ai_controller'
require_relative 'new_ai_controller'



# Set

set title: "Game",
    background: '#C4C4C4',
    width: 1100,
    height: 700



# Game

game = Game.new
human_player = game.human_player

interface = game.interface
interface.update

anims = game.anims



# Mouse

on :mouse_down do |e|
  next if anims.any?
  
  tiles = human_player.visible_tiles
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
