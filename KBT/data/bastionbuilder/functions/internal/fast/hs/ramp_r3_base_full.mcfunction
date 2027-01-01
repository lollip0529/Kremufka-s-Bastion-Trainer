execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~-2 ~13 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-11,posZ:0,name:"bastionbuilder:fast/hs/ramp/r3_from_r1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~-2 ~14 ~ redstone_block
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~ ~2 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/ramp/r3_from_r2"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~ ~3 ~1 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/ramp/r3"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/ramp/r3_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~1 redstone_block
