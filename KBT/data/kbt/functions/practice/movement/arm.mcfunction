effect clear @s minecraft:fire_resistance
effect clear @s minecraft:saturation
tag @s remove kbt.in_lobby
tag @s remove kbt.gp_respawn
scoreboard players set @a kbt.run 0
scoreboard players set @a kbt.gp_timer 0
data modify storage kbt:movement pos set from entity @s Pos
execute store result score @s kbt.start_x run data get storage kbt:movement pos[0] 1000
execute store result score @s kbt.start_z run data get storage kbt:movement pos[2] 1000
scoreboard players set @s kbt.jump 0
scoreboard players set @s kbt.climb 0
execute if predicate kbt:mined_since_arm run function kbt:practice/movement/mining/record
scoreboard players set @s kbt.run 1
function kbt:practice/saturation/start
