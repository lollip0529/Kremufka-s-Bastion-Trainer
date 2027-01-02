setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-32,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_oair_ar"}
execute if score #bb_tr_decay bastion.temp matches 2 run data modify block ~2 ~4 ~32 integrity set value 0.02f
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_0 bastion.temp
execute unless score #bb_tr_decay bastion.temp matches 0 run setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:42,posZ:-30,integrity:0.105f,name:"bastionbuilder:fast/tr/sh_rair_ar"}
execute if score #bb_tr_decay bastion.temp matches 2 run data modify block ~2 ~4 ~32 integrity set value 0.210f
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_1 bastion.temp
execute unless score #bb_tr_decay bastion.temp matches 0 run setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:-4,posZ:-30,integrity:0.01f,name:"bastionbuilder:fast/tr/sh_fgild_gr"}
execute store result block ~2 ~4 ~32 seed long 1 run scoreboard players get #bb_tr_shell_2 bastion.temp
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
