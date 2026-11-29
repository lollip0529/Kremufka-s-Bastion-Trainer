scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 968 128 1016 983 255 1031 minecraft:air replace
setblock 969 154 1017 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-25,posZ:-1,name:"kbt:imports/48702924/tile_21"}
setblock 969 155 1017 redstone_block
fill 968 128 1016 983 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
