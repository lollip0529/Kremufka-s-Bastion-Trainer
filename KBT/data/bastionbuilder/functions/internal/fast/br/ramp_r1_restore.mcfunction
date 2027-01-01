setblock ~ ~4 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/br/ramp/r1_gr"}
execute store result block ~ ~4 ~2 seed long 1 run scoreboard players get #bb_slot_rng bastion.temp
setblock ~ ~5 ~2 redstone_block
fill ~ ~4 ~2 ~ ~5 ~2 air
setblock ~ ~4 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-2,integrity:0.0001f,name:"bastionbuilder:fast/br/ramp/r1_ar"}
execute store result block ~ ~4 ~2 seed long 1 run scoreboard players get #bb_slot_air bastion.temp
setblock ~ ~5 ~2 redstone_block
fill ~ ~4 ~2 ~ ~5 ~2 air
