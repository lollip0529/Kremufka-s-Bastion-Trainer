execute if entity @s[tag=kbt.sat_pending] run function kbt:practice/saturation/cancel
effect clear @s minecraft:hunger
effect give @s minecraft:saturation 1 19 true
scoreboard players operation @s kbt.saturation = #saturation kbt.settings
execute unless score @s kbt.saturation matches 0..20 run scoreboard players set @s kbt.saturation 5
execute at @s run function kbt:practice/saturation/begin
