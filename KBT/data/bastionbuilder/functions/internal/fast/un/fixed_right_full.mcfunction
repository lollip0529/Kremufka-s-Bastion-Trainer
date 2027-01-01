setblock ~-18 ~43 ~18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/un/fixed_right"}
setblock ~-18 ~44 ~18 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-21 ~37 ~21 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-13,posZ:-3,name:"bastionbuilder:fast/un/fixed_right_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-21 ~38 ~21 redstone_block
