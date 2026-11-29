scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1048 128 968 1063 255 983 minecraft:air replace
fill 1048 128 968 1062 128 983 minecraft:lava[level=0] replace
fill 1063 128 968 1063 128 983 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
