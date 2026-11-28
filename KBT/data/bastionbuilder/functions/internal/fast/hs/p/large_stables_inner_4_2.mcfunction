execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:0,name:"bastionbuilder:fast/hs/p/large_stables_inner_4_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-7 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:0,name:"bastionbuilder:fast/hs/pb/large_stables_inner_4_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-7 redstone_block
execute positioned ~-7 ~1 ~-4 run function bastionbuilder:internal/place/mobs/hoglin
