setblock ~-2 ~45 ~-31 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/upper_hi"}
setblock ~-2 ~46 ~-31 redstone_block
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~47 ~-36 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-2,name:"bastionbuilder:fast/tr/upper_hi_ba"}
execute if score #run_floor kbt.settings matches 2 run setblock ~-2 ~48 ~-36 redstone_block
