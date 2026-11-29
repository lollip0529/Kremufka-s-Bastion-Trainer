scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1048 128 1032 1063 255 1047 minecraft:air replace
setblock 1050 129 1046 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-1,name:"kbt:imports/0394b77e/tile_62"}
setblock 1050 130 1046 redstone_block
fill 1048 128 1032 1062 128 1044 minecraft:lava[level=0] replace
setblock 1048 128 1045 minecraft:lava[level=1] replace
fill 1048 128 1046 1050 128 1047 minecraft:nether_bricks replace
setblock 1050 128 1045 minecraft:nether_bricks replace
fill 1052 128 1045 1062 128 1047 minecraft:lava[level=0] replace
fill 1063 128 1032 1063 128 1047 minecraft:netherrack replace
scoreboard players set #rp_copy kbt.settings 1
