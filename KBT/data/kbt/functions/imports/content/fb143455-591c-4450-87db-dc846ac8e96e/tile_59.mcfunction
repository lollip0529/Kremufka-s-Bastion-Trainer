scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1048 128 984 1063 255 999 minecraft:air replace
fill 1048 128 984 1062 128 999 minecraft:lava[level=0] replace
fill 1063 128 984 1063 128 999 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
