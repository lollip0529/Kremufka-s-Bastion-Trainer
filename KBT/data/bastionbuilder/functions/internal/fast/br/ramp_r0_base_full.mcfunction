execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~-2 ~13 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-6,posZ:0,name:"bastionbuilder:fast/br/ramp/r0_from_r1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~-2 ~14 ~ redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/br/ramp/r0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/br/ramp/r0_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
