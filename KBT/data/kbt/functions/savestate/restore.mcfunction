scoreboard players set #west_watch kbt.settings 0
difficulty easy
title @s actionbar {"text":"Restoring savestate","color":"aqua"}
execute store result score #ss_slot kbt.settings run data get storage kbt:savestate current.slot
function kbt:savestate/library/definition
scoreboard players set #pad_wanted kbt.settings 0
execute if score #pad_owned kbt.settings matches 1 if data storage kbt:savestate current{pad:1b} run scoreboard players set #pad_wanted kbt.settings 1
execute if score #lava_owned kbt.settings matches 1 if data storage kbt:savestate current{pad:2b} run scoreboard players set #pad_wanted kbt.settings 2
execute unless score #arena_pad kbt.settings = #pad_wanted kbt.settings run function kbt:arena/pad/swap
function kbt:savestate/rules_begin
scoreboard players set #ss_action kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1..2 as @e[type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:savestate/discard_entity
execute if score #arena_pad kbt.settings matches 1 as @e[type=!minecraft:player,x=1960,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:savestate/discard_entity
execute if score #arena_pad kbt.settings matches 2 as @e[type=!minecraft:player,x=1448,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:savestate/discard_entity
execute store success score #ss_fast kbt.settings if data storage kbt:savestate current{full:0b}
scoreboard players set #ss_tile_load kbt.settings 1
execute unless score #arena_pad kbt.settings matches 1..2 positioned 936 128 936 align xyz run function kbt:savestate/tiles/active
execute if score #arena_pad kbt.settings matches 1 positioned 1960 128 936 align xyz run function kbt:savestate/tiles/active
execute if score #arena_pad kbt.settings matches 2 positioned 1448 128 936 align xyz run function kbt:savestate/tiles/active
function kbt:savestate/entities
scoreboard players operation #ss_max_e kbt.settings > #ss_n kbt.settings
function kbt:savestate/clear_restore_drops
function kbt:savestate/rules_end
function kbt:arena/invalidate
execute if score #ss_fast kbt.settings matches 1 run scoreboard players set #arena_outer_dirty kbt.settings 0
execute if score #ss_fast kbt.settings matches 1 run scoreboard players set #arena_high_dirty kbt.settings 0
execute if score #ss_fast kbt.settings matches 1 store result score #arena_built_floor kbt.settings run data get storage kbt:savestate current.floor
execute if data storage kbt:savestate current.run_type store result score #run_type kbt.settings run data get storage kbt:savestate current.run_type
execute if data storage kbt:savestate current.run_floor store result score #run_floor kbt.settings run data get storage kbt:savestate current.run_floor
scoreboard players operation #arena_type kbt.settings = #run_type kbt.settings
scoreboard players set #arena_ready kbt.settings 1
function kbt:savestate/restore_runtime
function kbt:savestate/restore_scores
scoreboard players set #arena_drop_ticks kbt.settings 0
data modify storage kbt:loadouts runtime.items set from storage kbt:savestate current.inventory
function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items
scoreboard players set #rp_active kbt.settings 0
scoreboard players set #rt_state kbt.settings 0
scoreboard players set #rt_eligible kbt.settings 0
scoreboard players set #ph_valid kbt.settings 0
scoreboard players set @s kbt.gp_timer 0
scoreboard players set @s kbt.run 0
tag @s remove kbt.rp_runner
data modify storage kbt:route_timer session.eligible set value 0b
data modify storage kbt:route_timer display.status set value "SAVESTATE"
data modify storage kbt:route_timer display.status_separator set value " | "
summon minecraft:armor_stand 1000 250 1000 {Tags:["kbt.ss_anchor"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
data modify entity @e[type=minecraft:armor_stand,tag=kbt.ss_anchor,limit=1] Pos set from storage kbt:savestate current.pos
data modify entity @e[type=minecraft:armor_stand,tag=kbt.ss_anchor,limit=1] Rotation set from storage kbt:savestate current.rotation
tp @s @e[type=minecraft:armor_stand,tag=kbt.ss_anchor,limit=1]
tag @s add kbt.ss_waiting
scoreboard players set #ss_wait kbt.settings 1
gamemode spectator @s
scoreboard players set #ss_health_resume kbt.settings 0
execute if data storage kbt:savestate current.health run function kbt:savestate/player/health/restore
data modify storage kbt:savestate pos set from entity @s Pos
execute store result score #ss_x kbt.settings run data get storage kbt:savestate pos[0] 1000
execute store result score #ss_y kbt.settings run data get storage kbt:savestate pos[1] 1000
execute store result score #ss_z kbt.settings run data get storage kbt:savestate pos[2] 1000
scoreboard players set #ss_hud kbt.settings 0
function kbt:savestate/hud
playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1.0
scoreboard players set #arena_fire_dirty kbt.settings 1
