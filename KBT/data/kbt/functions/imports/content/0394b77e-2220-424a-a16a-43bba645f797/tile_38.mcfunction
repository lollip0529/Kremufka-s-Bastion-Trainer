scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1000 128 1032 1015 255 1047 minecraft:air replace
setblock 1000 130 1032 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_38"}
setblock 1000 131 1032 redstone_block
fill 1000 128 1032 1015 128 1047 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
