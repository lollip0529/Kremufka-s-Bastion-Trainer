setblock ~-5 ~43 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-11,posZ:-14,name:"bastionbuilder:fast/br/core_hi_ar"}
setblock ~-5 ~44 ~14 redstone_block
setblock ~-5 ~42 ~8 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-10,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/br/core_hi_gr"}
execute store result block ~-5 ~42 ~8 seed long 1 run scoreboard players get #bb_br_hi_0 bastion.temp
setblock ~-5 ~43 ~8 redstone_block
fill ~-5 ~42 ~8 ~-5 ~43 ~8 air
