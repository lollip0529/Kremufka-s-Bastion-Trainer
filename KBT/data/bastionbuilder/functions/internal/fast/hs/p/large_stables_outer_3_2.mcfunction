execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-3,name:"bastionbuilder:fast/hs/p/large_stables_outer_3_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-4 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-3,name:"bastionbuilder:fast/hs/pb/large_stables_outer_3_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~5 ~-4 redstone_block
setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:10,posY:-4,posZ:3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_3_2"}
execute positioned ~-13 ~4 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~5 ~-7 redstone_block
fill ~-13 ~4 ~-7 ~-13 ~5 ~-7 air
