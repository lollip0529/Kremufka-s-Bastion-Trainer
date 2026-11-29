scoreboard players set #rp_tile_cost kbt.settings 601
execute store success score #rp_copy kbt.settings run fill 1000 128 1000 1015 255 1015 minecraft:air replace
setblock 1000 130 1000 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_36"}
setblock 1000 131 1000 redstone_block
fill 1000 128 1000 1015 128 1015 minecraft:lava[level=0] replace
setblock 1001 137 1013 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_hoglin_stable","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":2193575076035955071L} replace
setblock 1003 143 1014 minecraft:chest[waterlogged=false,facing=north,type=single]{"LootTable":"minecraft:chests/bastion_hoglin_stable","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":1020380898599635688L} replace
scoreboard players set #rp_copy kbt.settings 1
