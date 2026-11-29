scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 984 128 1000 999 255 1015 minecraft:air replace
setblock 995 176 1008 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-8,name:"kbt:imports/48702924/tile_28_0"}
setblock 995 177 1008 redstone_block
setblock 984 154 1013 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-25,posZ:-8,name:"kbt:imports/48702924/tile_28_1"}
setblock 984 155 1013 redstone_block
fill 984 128 1000 999 128 1015 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
