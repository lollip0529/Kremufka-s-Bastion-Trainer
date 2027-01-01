execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~-2 ~13 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-7,posZ:0,name:"bastionbuilder:fast/hs/ramp/r2_from_r1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~-2 ~14 ~ redstone_block
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run setblock ~10 ~5 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:-1,posZ:-15,name:"bastionbuilder:fast/hs/ramp/r2_from_r3"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 2 run setblock ~10 ~6 ~15 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/ramp/r2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/ramp/r2_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
