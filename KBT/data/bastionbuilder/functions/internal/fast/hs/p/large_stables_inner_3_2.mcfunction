execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~3 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-7,name:"bastionbuilder:fast/hs/p/large_stables_inner_3_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-13 ~4 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~ ~-5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/hs/pb/large_stables_inner_3_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~1 ~-5 redstone_block
setblock ~-13 ~4 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:-1,posZ:6,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_3_2"}
execute positioned ~-13 ~4 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~5 ~-7 redstone_block
fill ~-13 ~4 ~-7 ~-13 ~5 ~-7 air
execute positioned ~-3 ~1 ~-3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-3 ~1 ~-6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~1 ~-5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
