execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:0,posZ:-7,name:"bastionbuilder:fast/hs/p/large_stables_inner_0_2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-11 ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/pb/large_stables_inner_0_2"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-13 ~1 ~-6 redstone_block
