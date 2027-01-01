setblock ~-18 ~43 ~18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/un/fixed_right_gr"}
execute store result block ~-18 ~43 ~18 seed long 1 run scoreboard players get #bb_un_right_0 bastion.temp
setblock ~-18 ~44 ~18 redstone_block
fill ~-18 ~43 ~18 ~-18 ~44 ~18 air
setblock ~-18 ~43 ~18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,integrity:0.0001f,name:"bastionbuilder:fast/un/fixed_right_gr"}
execute store result block ~-18 ~43 ~18 seed long 1 run scoreboard players get #bb_un_right_1 bastion.temp
setblock ~-18 ~44 ~18 redstone_block
fill ~-18 ~43 ~18 ~-18 ~44 ~18 air
