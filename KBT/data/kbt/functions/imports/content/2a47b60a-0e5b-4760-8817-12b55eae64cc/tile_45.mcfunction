scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 1016 1031 255 1031 minecraft:air replace
setblock 1016 154 1016 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_45"}
setblock 1016 155 1016 redstone_block
fill 1016 128 1016 1031 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
