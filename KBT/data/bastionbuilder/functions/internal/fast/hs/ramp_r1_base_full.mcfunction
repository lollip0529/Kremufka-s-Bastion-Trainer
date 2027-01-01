execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~2 ~11 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-6,posZ:-15,name:"bastionbuilder:fast/hs/ramp/r1_from_r2"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~2 ~12 ~15 redstone_block
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run setblock ~7 ~10 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:-6,posZ:-15,name:"bastionbuilder:fast/hs/ramp/r1_from_r3"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run setblock ~7 ~11 ~15 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~-2 ~19 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/hs/ramp/r1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~-2 ~20 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~19 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/hs/ramp/r1_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~20 ~ redstone_block
