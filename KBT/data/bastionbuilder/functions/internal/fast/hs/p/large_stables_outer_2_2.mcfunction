execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:0,name:"bastionbuilder:fast/hs/p/large_stables_outer_2_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:0,name:"bastionbuilder:fast/hs/pb/large_stables_outer_2_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-7 redstone_block
execute positioned ~-5 ~1 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-6 ~1 ~-3 run function bastionbuilder:internal/place/mobs/piglin
