setblock ~-5 ~42 ~8 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-10,posZ:-8,name:"bastionbuilder:fast/br/core_hi"}
setblock ~-5 ~43 ~8 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-1 ~40 ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-8,posZ:-10,name:"bastionbuilder:fast/br/core_hi_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-1 ~41 ~10 redstone_block
