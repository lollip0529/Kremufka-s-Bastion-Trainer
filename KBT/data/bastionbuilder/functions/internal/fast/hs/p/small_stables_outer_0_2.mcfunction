execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/p/small_stables_outer_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-6 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/pb/small_stables_outer_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-9 ~1 ~-6 redstone_block
setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_0_2"}
execute positioned ~-11 ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~5 ~-4 redstone_block
fill ~-11 ~4 ~-4 ~-11 ~5 ~-4 air
execute positioned ~-6 ~1 ~-3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-7 ~1 ~-1 run function bastionbuilder:internal/place/mobs/piglin
