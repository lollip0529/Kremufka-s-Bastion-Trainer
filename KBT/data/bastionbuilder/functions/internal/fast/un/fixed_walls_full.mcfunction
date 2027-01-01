setblock ~-16 ~ ~18 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/un/fixed_walls"}
setblock ~-16 ~1 ~18 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-15 ~21 ~48 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:-30,name:"bastionbuilder:fast/un/fixed_walls_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-15 ~22 ~48 redstone_block
