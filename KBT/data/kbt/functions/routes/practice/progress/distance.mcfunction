execute unless score #rp_pos_cached kbt.settings matches 1 run data modify storage kbt:route_runtime runner_pos set from entity @a[tag=kbt.rp_runner,limit=1] Pos
scoreboard players set #rp_pos_cached kbt.settings 1
data modify storage kbt:route_runtime gate_pos set from entity @s Pos
scoreboard players set #rp_distance kbt.settings 0
execute store result score #rp_gate_pos kbt.settings run data get storage kbt:route_runtime gate_pos[0] 1000
execute store result score #rp_player_pos kbt.settings run data get storage kbt:route_runtime runner_pos[0] 1000
scoreboard players operation #rp_gate_pos kbt.settings -= #rp_player_pos kbt.settings
scoreboard players operation #rp_gate_pos kbt.settings *= #rp_gate_pos kbt.settings
scoreboard players operation #rp_distance kbt.settings += #rp_gate_pos kbt.settings
execute store result score #rp_gate_pos kbt.settings run data get storage kbt:route_runtime gate_pos[1] 1000
execute store result score #rp_player_pos kbt.settings run data get storage kbt:route_runtime runner_pos[1] 1000
scoreboard players operation #rp_gate_pos kbt.settings -= #rp_player_pos kbt.settings
scoreboard players operation #rp_gate_pos kbt.settings *= #rp_gate_pos kbt.settings
scoreboard players operation #rp_distance kbt.settings += #rp_gate_pos kbt.settings
execute store result score #rp_gate_pos kbt.settings run data get storage kbt:route_runtime gate_pos[2] 1000
execute store result score #rp_player_pos kbt.settings run data get storage kbt:route_runtime runner_pos[2] 1000
scoreboard players operation #rp_gate_pos kbt.settings -= #rp_player_pos kbt.settings
scoreboard players operation #rp_gate_pos kbt.settings *= #rp_gate_pos kbt.settings
scoreboard players operation #rp_distance kbt.settings += #rp_gate_pos kbt.settings
scoreboard players operation #rp_radius2 kbt.settings = @s kbt.rp_radius
scoreboard players operation #rp_radius2 kbt.settings *= #rp_radius2 kbt.settings
