execute if block ~ ~ ~ minecraft:piston_head run setblock ~ ~ ~ minecraft:air
execute if block ~ ~ ~ minecraft:moving_piston run setblock ~ ~ ~ minecraft:air
scoreboard players set #lava_refresh_cell kbt.settings 0
execute if block ~ ~ ~ minecraft:air store success score #lava_refresh_cell kbt.settings run setblock ~ ~ ~ minecraft:barrier
execute if score #lava_refresh_cell kbt.settings matches 1 run setblock ~ ~ ~ minecraft:air
