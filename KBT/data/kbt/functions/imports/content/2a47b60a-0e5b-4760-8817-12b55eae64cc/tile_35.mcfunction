scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 1000 128 984 1015 255 999 minecraft:air replace
setblock 1000 177 984 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/2a47b60a/tile_35_0"}
setblock 1000 178 984 redstone_block
setblock 1000 173 984 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-43,posZ:0,name:"kbt:imports/2a47b60a/tile_35_1"}
setblock 1000 174 984 redstone_block
fill 1000 128 984 1015 128 999 minecraft:lava[level=0] replace
setblock 1009 171 991 minecraft:chest[waterlogged=false,facing=east,type=left]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":8788478919957787180L} replace
setblock 1009 171 992 minecraft:chest[waterlogged=false,facing=east,type=right]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":7877101082178958164L} replace
setblock 1009 171 996 minecraft:chest[waterlogged=false,facing=east,type=single]{"LootTable":"minecraft:chests/bastion_other","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":1678655615680350603L} replace
scoreboard players set #rp_copy kbt.settings 1
