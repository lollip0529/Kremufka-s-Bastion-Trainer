scoreboard players set #rp_tile_cost kbt.settings 530
execute store success score #rp_copy kbt.settings run fill 1016 128 1032 1031 255 1047 minecraft:air replace
setblock 1016 140 1032 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-10,posZ:0,name:"kbt:imports/0394b77e/tile_46"}
setblock 1016 141 1032 redstone_block
fill 1016 128 1032 1031 128 1047 minecraft:lava[level=0] replace
setblock 1028 149 1034 minecraft:chest[waterlogged=false,facing=west,type=single]{"LootTable":"minecraft:chests/bastion_hoglin_stable","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-739538106237512812L} replace
scoreboard players set #rp_copy kbt.settings 1
