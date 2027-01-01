execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~2 ~-13 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/hs/sw/sw1_from_sw0"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~3 ~-13 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/sw/sw1"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-15 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/sw/sw1_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-15 redstone_block
