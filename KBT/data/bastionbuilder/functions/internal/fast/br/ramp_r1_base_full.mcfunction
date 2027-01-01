execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~1 ~17 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-9,posZ:0,name:"bastionbuilder:fast/br/ramp/r1_from_r0"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~1 ~18 ~ redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~-2 ~19 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/br/ramp/r1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-2 ~20 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~19 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/br/ramp/r1_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~20 ~ redstone_block
