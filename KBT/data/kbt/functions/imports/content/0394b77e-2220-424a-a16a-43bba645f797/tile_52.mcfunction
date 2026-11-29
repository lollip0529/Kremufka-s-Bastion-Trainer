scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1032 128 1000 1047 255 1015 minecraft:air replace
fill 1032 128 1000 1047 128 1015 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
