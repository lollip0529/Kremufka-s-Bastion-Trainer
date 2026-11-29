scoreboard players set #rp_tile_cost kbt.settings 1557
execute store success score #rp_copy kbt.settings run fill 984 128 1032 999 255 1047 minecraft:air replace
setblock 984 129 1032 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_30"}
setblock 984 130 1032 redstone_block
fill 984 128 1032 999 128 1047 minecraft:lava[level=0] replace
setblock 988 156 1036 minecraft:chest[waterlogged=false,facing=west,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7587282666114896388L} replace
scoreboard players set #rp_copy kbt.settings 1
