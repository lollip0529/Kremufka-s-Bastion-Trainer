scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 984 128 1016 999 255 1031 minecraft:air replace
setblock 984 176 1016 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_29_0"}
setblock 984 177 1016 redstone_block
setblock 984 129 1016 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/0394b77e/tile_29_1"}
setblock 984 130 1016 redstone_block
fill 984 128 1016 999 128 1031 minecraft:lava[level=0] replace
setblock 996 133 1029 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7608764956521724644L} replace
setblock 991 170 1023 minecraft:chest[waterlogged=false,facing=east,type=left]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7514573370221056386L} replace
setblock 991 170 1024 minecraft:chest[waterlogged=false,facing=east,type=right]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-3824402572981906131L} replace
setblock 991 170 1027 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-5577967164291058339L} replace
scoreboard players set #rp_copy kbt.settings 1
