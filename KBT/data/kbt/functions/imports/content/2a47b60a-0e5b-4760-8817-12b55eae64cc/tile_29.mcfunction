scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 984 128 1016 999 255 1031 minecraft:air replace
setblock 995 176 1021 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-5,name:"kbt:imports/2a47b60a/tile_29_0"}
setblock 995 177 1021 redstone_block
setblock 984 154 1016 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-25,posZ:0,name:"kbt:imports/2a47b60a/tile_29_1"}
setblock 984 155 1016 redstone_block
fill 984 128 1016 999 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
