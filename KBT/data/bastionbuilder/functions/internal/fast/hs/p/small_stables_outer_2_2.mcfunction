execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-3,name:"bastionbuilder:fast/hs/p/small_stables_outer_2_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~5 ~-4 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~-7 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/small_stables_outer_2_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~-7 redstone_block
setblock ~-9 ~2 ~-5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_2_2"}
execute positioned ~-9 ~2 ~-5 run function bastionbuilder:internal/fast/seed_sb
setblock ~-9 ~3 ~-5 redstone_block
fill ~-9 ~2 ~-5 ~-9 ~3 ~-5 air
execute positioned ~-6 ~1 ~-2 run function bastionbuilder:internal/place/mobs/hoglin
