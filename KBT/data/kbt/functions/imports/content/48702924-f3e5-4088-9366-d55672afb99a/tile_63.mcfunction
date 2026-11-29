scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1048 128 1048 1063 255 1063 minecraft:air replace
fill 1048 128 1048 1062 128 1062 minecraft:lava[level=0] replace
fill 1048 128 1063 1063 128 1063 minecraft:netherrack replace
fill 1063 128 1048 1063 128 1062 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
