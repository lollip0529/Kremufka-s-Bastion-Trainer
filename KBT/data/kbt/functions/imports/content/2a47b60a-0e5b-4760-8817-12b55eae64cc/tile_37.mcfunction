scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 1000 128 1016 1015 255 1031 minecraft:air replace
setblock 1000 177 1016 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_37_0"}
setblock 1000 178 1016 redstone_block
setblock 1000 130 1016 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_37_1"}
setblock 1000 131 1016 redstone_block
fill 1000 128 1016 1015 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
