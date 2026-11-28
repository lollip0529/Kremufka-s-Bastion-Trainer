data merge block ~6 ~3 ~4 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/ramp/r3_ar"}
setblock ~ ~1 ~1 redstone_block
setblock ~ ~1 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:0,name:"bastionbuilder:fast/hs/ramp/r3_gr"}
setblock ~ ~2 ~ redstone_block
fill ~ ~1 ~ ~ ~2 ~ air
