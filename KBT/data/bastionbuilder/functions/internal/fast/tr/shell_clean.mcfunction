setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-32,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_oair_ar"}
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_0 bastion.temp
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:42,posZ:-30,integrity:0.105f,name:"bastionbuilder:fast/tr/sh_rair_ar"}
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_1 bastion.temp
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:-4,posZ:-30,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_fgild_gr"}
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_2 bastion.temp
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
