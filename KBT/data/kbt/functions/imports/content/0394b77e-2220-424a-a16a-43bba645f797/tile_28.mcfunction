scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 984 128 1000 999 255 1015 minecraft:air replace
setblock 984 176 1000 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_28_0"}
setblock 984 177 1000 redstone_block
setblock 984 129 1000 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_28_1"}
setblock 984 130 1000 redstone_block
fill 984 128 1000 999 128 1015 minecraft:lava[level=0] replace
setblock 991 136 1006 minecraft:chest[waterlogged=false,facing=south,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7555885472112996067L} replace
setblock 989 170 1007 minecraft:chest[waterlogged=false,facing=east,type=left]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7534403181706167811L} replace
setblock 989 170 1008 minecraft:chest[waterlogged=false,facing=east,type=right]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-4461419471984366783L} replace
setblock 989 170 1011 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-2692325606418674479L} replace
scoreboard players set #rp_copy kbt.settings 1
