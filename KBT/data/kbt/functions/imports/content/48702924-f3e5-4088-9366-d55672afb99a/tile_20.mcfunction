scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 968 128 1000 983 255 1015 minecraft:air replace
setblock 969 154 1014 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-25,posZ:-7,name:"kbt:imports/48702924/tile_20"}
setblock 969 155 1014 redstone_block
fill 968 128 1000 983 128 1015 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
