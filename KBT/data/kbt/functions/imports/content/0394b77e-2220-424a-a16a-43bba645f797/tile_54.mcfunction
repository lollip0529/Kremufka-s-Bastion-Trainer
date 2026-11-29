scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1032 128 1032 1047 255 1047 minecraft:air replace
setblock 1045 130 1047 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-2,name:"kbt:imports/0394b77e/tile_54"}
setblock 1045 131 1047 redstone_block
fill 1032 128 1032 1047 128 1044 minecraft:lava[level=0] replace
fill 1032 128 1045 1044 128 1047 minecraft:lava[level=0] replace
fill 1045 128 1045 1045 128 1047 minecraft:lava[level=1] replace
fill 1046 128 1045 1046 128 1047 minecraft:nether_bricks replace
setblock 1047 128 1045 minecraft:lava[level=1] replace
fill 1047 128 1046 1047 128 1047 minecraft:nether_bricks replace
scoreboard players set #rp_copy kbt.settings 1
