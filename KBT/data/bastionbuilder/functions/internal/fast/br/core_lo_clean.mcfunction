setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,integrity:0.01f,name:"bastionbuilder:fast/br/core_lo_gr"}
execute store result block ~ ~ ~ seed long 1 run scoreboard players get #bb_br_lo_0 bastion.temp
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ air
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,integrity:0.0001f,name:"bastionbuilder:fast/br/core_lo_ar"}
execute store result block ~ ~ ~ seed long 1 run scoreboard players get #bb_br_lo_1 bastion.temp
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ air
