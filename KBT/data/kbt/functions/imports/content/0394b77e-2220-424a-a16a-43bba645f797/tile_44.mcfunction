scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1016 128 1000 1031 255 1015 minecraft:air replace
setblock 1016 134 1008 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-8,name:"kbt:imports/0394b77e/tile_44"}
setblock 1016 135 1008 redstone_block
fill 1016 128 1000 1031 128 1015 minecraft:lava[level=0] replace
setblock 1026 137 1009 minecraft:chest[waterlogged=false,facing=south,type=single]{"LootTable":"minecraft:chests/bastion_hoglin_stable","keepPacked":0b,"id":"minecraft:chest","LootTableSeed":-5061145838200562927L} replace
scoreboard players set #rp_copy kbt.settings 1
