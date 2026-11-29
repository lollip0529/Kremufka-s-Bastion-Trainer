scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 1000 1031 255 1015 minecraft:air replace
setblock 1016 154 1015 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-15,name:"kbt:imports/48702924/tile_44"}
setblock 1016 155 1015 redstone_block
fill 1016 128 1000 1031 128 1015 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
