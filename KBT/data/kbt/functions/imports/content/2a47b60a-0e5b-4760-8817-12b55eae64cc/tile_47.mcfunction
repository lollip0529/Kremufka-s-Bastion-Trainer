scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1016 128 1048 1031 255 1063 minecraft:air replace
fill 1016 128 1048 1031 128 1062 minecraft:lava[level=0] replace
fill 1016 128 1063 1031 128 1063 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
