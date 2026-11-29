scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 1016 1031 255 1031 minecraft:air replace
setblock 1017 136 1017 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-6,posZ:-1,name:"kbt:imports/0394b77e/tile_45"}
setblock 1017 137 1017 redstone_block
fill 1016 128 1016 1031 128 1031 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
