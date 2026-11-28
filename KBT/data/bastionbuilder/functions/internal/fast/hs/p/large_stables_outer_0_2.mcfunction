execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-7,name:"bastionbuilder:fast/hs/p/large_stables_outer_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-7,name:"bastionbuilder:fast/hs/pb/large_stables_outer_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~ redstone_block
execute positioned ~-4 ~1 ~-4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-7 ~1 ~-2 run function bastionbuilder:internal/place/mobs/piglin
