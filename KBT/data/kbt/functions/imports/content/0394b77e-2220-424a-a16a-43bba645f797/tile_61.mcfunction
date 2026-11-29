scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1048 128 1016 1063 255 1031 minecraft:air replace
fill 1048 128 1016 1062 128 1031 minecraft:lava[level=0] replace
fill 1063 128 1016 1063 128 1031 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
