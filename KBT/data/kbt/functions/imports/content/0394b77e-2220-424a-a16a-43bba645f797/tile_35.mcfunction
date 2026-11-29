scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1000 128 984 1015 255 999 minecraft:air replace
fill 1000 128 984 1015 128 999 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
