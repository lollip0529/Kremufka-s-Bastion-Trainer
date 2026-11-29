scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 1032 1031 255 1047 minecraft:air replace
setblock 1016 177 1045 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"kbt:imports/2a47b60a/tile_46_0"}
setblock 1016 178 1045 redstone_block
setblock 1016 130 1032 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_46_1"}
setblock 1016 131 1032 redstone_block
fill 1016 128 1032 1031 128 1047 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
