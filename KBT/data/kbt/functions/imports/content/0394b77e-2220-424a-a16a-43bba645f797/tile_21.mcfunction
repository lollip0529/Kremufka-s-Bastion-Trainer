scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 968 128 1016 983 255 1031 minecraft:air replace
setblock 982 172 1016 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-6,posZ:0,name:"kbt:imports/0394b77e/tile_21"}
setblock 982 173 1016 redstone_block
fill 968 128 1016 983 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
