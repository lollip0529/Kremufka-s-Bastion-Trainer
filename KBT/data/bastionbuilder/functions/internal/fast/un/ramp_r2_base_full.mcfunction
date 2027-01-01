execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~ ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:0,name:"bastionbuilder:fast/un/ramp/r2_from_r0"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 0 run setblock ~ ~6 ~ redstone_block
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~ ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:0,name:"bastionbuilder:fast/un/ramp/r2_from_r1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 if score #bb_slot_prev bastion.temp matches 1 run setblock ~ ~6 ~ redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/ramp/r2"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/ramp/r2_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
