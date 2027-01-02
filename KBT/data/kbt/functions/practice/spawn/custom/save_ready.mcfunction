scoreboard players operation #cs_type kbt.settings = #run_type kbt.settings
function kbt:practice/spawn/custom/list
scoreboard players add #cs_count kbt.settings 1
data modify storage kbt:custom_spawns entry set value {}
data modify storage kbt:custom_spawns entry.pos set from entity @s Pos
execute if score #arena_pad kbt.settings matches 1..2 run function kbt:practice/spawn/custom/normalize
data modify storage kbt:custom_spawns entry.bastion_shift set value 1b
execute if score #cs_type kbt.settings matches 0 run data modify storage kbt:custom_spawns entry.bridge_z_shift set value 1b
execute if score #cs_type kbt.settings matches 0 run data modify storage kbt:custom_spawns entry.bridge_x_shift set value 1b
execute if score #cs_type kbt.settings matches 3 run data modify storage kbt:custom_spawns entry.stables_shift set value 1b
execute if score #cs_type kbt.settings matches 1 run data modify storage kbt:custom_spawns entry.treasure_shift set value 1b
data modify storage kbt:custom_spawns entry.rotation set from entity @s Rotation
execute store result storage kbt:custom_spawns entry.id int 1 run scoreboard players get #cs_count kbt.settings
scoreboard players set #cs_saved kbt.settings 0
execute in minecraft:the_nether if block -1004 254 1003 minecraft:air if block -1004 255 1003 minecraft:air run function kbt:practice/spawn/custom/save_commit
execute unless score #cs_saved kbt.settings matches 1 run tellraw @s {"text":"The temporary text helper is unavailable; the spawnpoint was not saved","color":"red"}
data remove storage kbt:custom_spawns entry
data remove storage kbt:custom_spawns queue
