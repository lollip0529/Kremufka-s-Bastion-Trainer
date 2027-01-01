setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/br/ramp/r0_gr"}
execute store result block ~ ~1 ~6 seed long 1 run scoreboard players get #bb_slot_rng bastion.temp
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
setblock ~ ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-6,integrity:0.0001f,name:"bastionbuilder:fast/br/ramp/r0_ar"}
execute store result block ~ ~1 ~6 seed long 1 run scoreboard players get #bb_slot_air bastion.temp
setblock ~ ~2 ~6 redstone_block
fill ~ ~1 ~6 ~ ~2 ~6 air
