execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/large_stables_inner_3_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/large_stables_inner_3_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
setblock ~ ~3 ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:10,posY:0,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_3_0"}
execute positioned ~ ~3 ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~4 redstone_block
fill ~ ~3 ~4 ~ ~4 ~4 air
execute positioned ~3 ~1 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~3 ~1 ~6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~1 ~5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
