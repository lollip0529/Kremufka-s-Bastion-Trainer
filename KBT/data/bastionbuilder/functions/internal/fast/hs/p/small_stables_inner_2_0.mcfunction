execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/small_stables_inner_2_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/small_stables_inner_2_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~1 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_2_0"}
execute positioned ~1 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~1 ~1 redstone_block
fill ~1 ~ ~1 ~1 ~1 ~1 air
execute positioned ~4 ~1 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~1 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~7 ~1 ~2 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~3 ~1 ~6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
