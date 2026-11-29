scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 968 128 1000 983 255 1015 minecraft:air replace
setblock 980 176 1000 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_20_0"}
setblock 980 177 1000 redstone_block
setblock 980 172 1000 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-43,posZ:0,name:"kbt:imports/0394b77e/tile_20_1"}
setblock 980 173 1000 redstone_block
fill 968 128 1000 983 128 1015 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
