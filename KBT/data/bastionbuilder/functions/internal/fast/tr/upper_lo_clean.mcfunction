setblock ~-2 ~-3 ~-20 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-11,integrity:0.01f,name:"bastionbuilder:fast/tr/upper_lo_gr"}
execute store result block ~-2 ~-3 ~-20 seed long 1 run scoreboard players get #bb_tr_low_0 bastion.temp
setblock ~-2 ~-2 ~-20 redstone_block
fill ~-2 ~-3 ~-20 ~-2 ~-2 ~-20 air
