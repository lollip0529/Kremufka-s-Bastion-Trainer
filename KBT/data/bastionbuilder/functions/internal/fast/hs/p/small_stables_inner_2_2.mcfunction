execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~3 ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-1,name:"bastionbuilder:fast/hs/p/small_stables_inner_2_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~4 ~-6 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~3 ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-1,name:"bastionbuilder:fast/hs/pb/small_stables_inner_2_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~4 ~-6 redstone_block
setblock ~-8 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_2_2"}
execute positioned ~-8 ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-8 ~5 ~-4 redstone_block
fill ~-8 ~4 ~-4 ~-8 ~5 ~-4 air
execute positioned ~-4 ~1 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-6 ~1 ~-4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-7 ~1 ~-2 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~-3 ~1 ~-6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
