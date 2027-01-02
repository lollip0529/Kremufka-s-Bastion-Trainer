execute if score #ui_cd_active kbt.settings matches 1.. run function kbt:ui/pufferfish_cd_tick
function kbt:settings/presets/tick
function kbt:credits/tick
function kbt:routes/settings/tick
function kbt:debug/glow/tick
function kbt:debug/info/tick
function kbt:practice/movement/selector/tick
function kbt:misc/selector/tick
function kbt:misc/gold/tick
function kbt:misc/gold/buttons/tick
function kbt:movement/specific/tick
function kbt:movement/playlists/ui/tick
function kbt:route_browser/test/tick
function kbt:routes/tutorial/tick
function kbt:routes/lobby/buttons/tick

function kbt:pb_info/tick
execute unless score #arena_blocks_dirty kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1..2 if entity @a[gamemode=creative,x=928,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute unless score #arena_blocks_dirty kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 if entity @a[gamemode=creative,x=1952,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute unless score #arena_blocks_dirty kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 if entity @a[gamemode=creative,x=1440,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/mark_creative_dirty
execute if score #pad_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1 if entity @a[gamemode=!spectator,x=1952,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/pad/invalidate_buried
execute if score #lava_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 2 if entity @a[gamemode=!spectator,x=1440,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/pad/invalidate_lava
execute if score #arena_pad kbt.settings matches 1..2 if entity @a[gamemode=!spectator,x=928,y=120,z=928,dx=143,dy=143,dz=143] run function kbt:arena/pad/invalidate_home
execute if score #arena_built_floor kbt.settings matches 2 if score #arena_built_type kbt.settings matches 0..3 if score #arena_buried_dirty kbt.settings matches 0 run function kbt:arena/buried/watch_players
execute if score #buried_grace kbt.settings matches 1.. if entity @a[gamemode=survival,scores={kbt.run=1..2}] run scoreboard players remove #buried_grace kbt.settings 1
execute if score #west_watch kbt.settings matches 1..2 run function kbt:arena/west/watch
