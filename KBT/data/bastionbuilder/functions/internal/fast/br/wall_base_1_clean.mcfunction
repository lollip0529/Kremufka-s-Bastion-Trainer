fill ~2 ~ ~32 ~17 ~23 ~47 blackstone replace gilded_blackstone
setblock ~2 ~ ~32 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.0001f,name:"bastionbuilder:fast/br/wall_base_1_ar"}
execute store result block ~2 ~ ~32 seed long 1 run scoreboard players get #bb_br_wall_1 bastion.temp
setblock ~2 ~1 ~32 redstone_block
fill ~2 ~ ~32 ~2 ~1 ~32 air
