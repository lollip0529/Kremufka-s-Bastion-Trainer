scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 1000 128 1032 1015 255 1047 minecraft:air replace
setblock 1000 177 1032 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_38_0"}
setblock 1000 178 1032 redstone_block
setblock 1000 173 1032 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-43,posZ:0,name:"kbt:imports/2a47b60a/tile_38_1"}
setblock 1000 174 1032 redstone_block
fill 1000 128 1032 1015 128 1047 minecraft:lava[level=0] replace
setblock 1009 171 1039 minecraft:chest[waterlogged=false,facing=east,type=left]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":9059486287753068467L} replace
setblock 1009 171 1040 minecraft:chest[waterlogged=false,facing=east,type=right]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-6977711240211100735L} replace
setblock 1009 171 1044 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-8075560640469076805L} replace
scoreboard players set #rp_copy kbt.settings 1
