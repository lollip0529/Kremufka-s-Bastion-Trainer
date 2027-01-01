setblock ~2 ~ ~32 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/br/wall_base_1"}
setblock ~2 ~1 ~32 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~2 ~ ~34 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-2,name:"bastionbuilder:fast/br/wall_base_1_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~2 ~1 ~34 redstone_block
