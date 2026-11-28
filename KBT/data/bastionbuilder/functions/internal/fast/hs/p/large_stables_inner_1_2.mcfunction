execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-3,name:"bastionbuilder:fast/hs/p/large_stables_inner_1_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~5 ~-4 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-3,name:"bastionbuilder:fast/hs/pb/large_stables_inner_1_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~5 ~-4 redstone_block
setblock ~-13 ~3 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:-1,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_1_2"}
execute positioned ~-13 ~3 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~4 ~ redstone_block
fill ~-13 ~3 ~ ~-13 ~4 ~ air
execute positioned ~-6 ~1 ~-3 run function bastionbuilder:internal/place/mobs/hoglin
