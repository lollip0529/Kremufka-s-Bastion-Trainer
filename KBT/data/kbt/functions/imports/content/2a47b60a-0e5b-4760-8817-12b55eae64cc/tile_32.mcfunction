scoreboard players set #rp_tile_cost kbt.settings 64
execute store success score #rp_copy kbt.settings run fill 1000 128 936 1015 255 951 minecraft:air replace
fill 1000 128 936 1015 128 936 minecraft:netherrack replace
fill 1000 128 937 1015 128 951 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
