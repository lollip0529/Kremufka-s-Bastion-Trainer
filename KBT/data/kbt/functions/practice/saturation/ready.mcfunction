function kbt:practice/saturation/cancel
gamemode survival @s
execute store result score @s kbt.start_x run data get entity @s Pos[0] 1000
execute store result score @s kbt.start_z run data get entity @s Pos[2] 1000
scoreboard players set @s kbt.jump 0
scoreboard players set @s kbt.climb 0
function kbt:practice/movement/mining/reset
