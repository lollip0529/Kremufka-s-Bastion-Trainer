execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~18 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-10,posZ:-2,name:"bastionbuilder:fast/br/leg/l0_from_l1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~19 ~2 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/br/leg/l0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/br/leg/l0_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~ redstone_block
