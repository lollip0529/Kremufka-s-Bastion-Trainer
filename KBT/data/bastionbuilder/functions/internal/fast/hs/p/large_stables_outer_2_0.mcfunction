execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/p/large_stables_outer_2_0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/pb/large_stables_outer_2_0"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute positioned ~5 ~1 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~1 ~3 run function bastionbuilder:internal/place/mobs/piglin
