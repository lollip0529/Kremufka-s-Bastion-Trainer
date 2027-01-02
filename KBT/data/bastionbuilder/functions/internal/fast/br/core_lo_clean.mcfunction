# The three boxes stop below each rampart and short of the legs.
fill ~2 ~ ~-16 ~17 ~23 ~-1 blackstone replace gilded_blackstone
fill ~ ~ ~ ~15 ~23 ~31 blackstone replace gilded_blackstone
fill ~ ~24 ~ ~22 ~31 ~31 blackstone replace gilded_blackstone
setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-16,integrity:0.0001f,name:"bastionbuilder:fast/br/core_lo_ar"}
execute store result block ~ ~ ~ seed long 1 run scoreboard players get #bb_br_lo_1 bastion.temp
setblock ~ ~1 ~ redstone_block
fill ~ ~ ~ ~ ~1 ~ air
