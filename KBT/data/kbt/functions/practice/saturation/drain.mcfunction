scoreboard players operation #sat_excess kbt.settings = #sat_int kbt.settings
scoreboard players operation #sat_excess kbt.settings -= @s kbt.saturation
execute if score #sat_excess kbt.settings matches 1 run function kbt:practice/saturation/hunger_one
execute if score #sat_excess kbt.settings matches 2.. run effect give @s minecraft:hunger 1 255 true
