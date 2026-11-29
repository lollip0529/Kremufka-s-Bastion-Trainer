scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 968 128 1032 983 255 1047 minecraft:air replace
setblock 982 129 1032 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_22"}
setblock 982 130 1032 redstone_block
fill 968 128 1032 983 128 1047 minecraft:lava[level=0] replace
scoreboard players set #rp_copy kbt.settings 1
