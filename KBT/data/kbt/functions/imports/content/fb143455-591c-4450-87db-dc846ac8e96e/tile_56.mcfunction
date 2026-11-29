scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1048 128 936 1063 255 951 minecraft:air replace
fill 1048 128 936 1063 128 936 minecraft:netherrack replace
fill 1048 128 937 1062 128 951 minecraft:lava[level=0] replace
fill 1063 128 937 1063 128 951 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
