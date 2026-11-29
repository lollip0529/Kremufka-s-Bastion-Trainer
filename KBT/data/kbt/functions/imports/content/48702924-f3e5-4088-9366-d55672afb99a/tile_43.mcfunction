scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 984 1031 255 999 minecraft:air replace
setblock 1016 177 997 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-3,name:"kbt:imports/48702924/tile_43_0"}
setblock 1016 178 997 redstone_block
setblock 1016 130 984 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/48702924/tile_43_1"}
setblock 1016 131 984 redstone_block
fill 1016 128 984 1031 128 999 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
