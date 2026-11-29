scoreboard players set #rp_tile_cost kbt.settings 2048
execute store success score #rp_copy kbt.settings run fill 1000 128 1000 1015 255 1015 minecraft:air replace
setblock 1000 177 1008 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-8,name:"kbt:imports/fb143455/tile_36_0"}
setblock 1000 178 1008 redstone_block
setblock 1000 130 1000 structure_block{mode:"LOAD",rotation:"NONE",name:"kbt:imports/fb143455/tile_36_1"}
setblock 1000 131 1000 redstone_block
fill 1000 128 1000 1015 128 1015 minecraft:lava[level=0] replace
setblock 1009 178 1004 minecraft:chest[waterlogged=false,facing=south,type=single]{"LootTable":"minecraft:chests/bastion_bridge","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-7626485576474097138L} replace
scoreboard players set #rp_copy kbt.settings 1
