setblock ~-31 ~24 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-3,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/bridge_ar"}
execute store result block ~-31 ~24 ~14 seed long 1 run scoreboard players get #bb_br_bridge_0 bastion.temp
setblock ~-31 ~25 ~14 redstone_block
fill ~-31 ~24 ~14 ~-31 ~25 ~14 air
