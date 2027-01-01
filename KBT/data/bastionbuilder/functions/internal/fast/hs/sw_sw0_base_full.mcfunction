execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~ ~-11 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/hs/sw/sw0_from_sw1"}
execute if score #bb_buried_same kbt.settings matches 1 if score #bb_clean kbt.settings matches 1 run setblock ~ ~1 ~-11 redstone_block
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/sw/sw0"}
execute unless score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-15 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~ ~-15 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/hs/sw/sw0_b"}
execute if score #run_floor kbt.settings matches 2 run setblock ~ ~1 ~-15 redstone_block
