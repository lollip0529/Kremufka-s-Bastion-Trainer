scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1032 128 1048 1047 255 1063 minecraft:air replace
setblock 1045 130 1048 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,name:"kbt:imports/0394b77e/tile_55"}
setblock 1045 131 1048 redstone_block
fill 1032 128 1048 1044 128 1062 minecraft:lava[level=0] replace
fill 1032 128 1063 1047 128 1063 minecraft:netherrack replace
fill 1045 128 1048 1045 128 1052 minecraft:lava[level=1] replace
fill 1045 128 1053 1047 128 1062 minecraft:lava[level=0] replace
fill 1046 128 1048 1047 128 1051 minecraft:nether_bricks replace
fill 1046 128 1052 1047 128 1052 minecraft:lava[level=1] replace
scoreboard players set #rp_copy kbt.settings 1
