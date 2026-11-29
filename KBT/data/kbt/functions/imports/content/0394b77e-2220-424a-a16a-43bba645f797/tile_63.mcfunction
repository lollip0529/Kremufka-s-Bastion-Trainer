scoreboard players set #rp_tile_cost kbt.settings 512
execute store success score #rp_copy kbt.settings run fill 1048 128 1048 1063 255 1063 minecraft:air replace
setblock 1048 130 1052 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-4,name:"kbt:imports/0394b77e/tile_63"}
setblock 1048 131 1052 redstone_block
fill 1048 128 1048 1050 128 1051 minecraft:nether_bricks replace
fill 1048 128 1053 1062 128 1062 minecraft:lava[level=0] replace
fill 1048 128 1063 1063 128 1063 minecraft:netherrack replace
fill 1052 128 1048 1062 128 1052 minecraft:lava[level=0] replace
fill 1063 128 1048 1063 128 1062 minecraft:netherrack replace
setblock 1048 130 1049 minecraft:spawner{"MaxNearbyEntities":6s,"RequiredPlayerRange":16s,"SpawnCount":4s,"SpawnData":{"id":"minecraft:blaze"},"MaxSpawnDelay":800s,"Delay":137s,"keepPacked":0b,"id":"minecraft:mob_spawner","SpawnRange":4s,"MinSpawnDelay":200s,"SpawnPotentials":[{"Entity":{"id":"minecraft:blaze"},"Weight":1}]} replace
scoreboard players set #rp_copy kbt.settings 1
