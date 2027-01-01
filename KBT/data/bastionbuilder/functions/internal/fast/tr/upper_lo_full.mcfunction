setblock ~-2 ~-3 ~-31 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/upper_lo"}
setblock ~-2 ~-2 ~-31 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~-3 ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,name:"bastionbuilder:fast/tr/upper_lo_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~-2 ~-22 redstone_block
