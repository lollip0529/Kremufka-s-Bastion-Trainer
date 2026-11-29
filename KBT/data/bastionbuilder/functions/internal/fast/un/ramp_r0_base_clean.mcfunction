data merge block ~7 ~17 ~7 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~8 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~12 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/un/ramp/r0_ar"}
setblock ~ ~1 ~1 redstone_block
setblock ~7 ~10 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-7,posY:-10,posZ:-15,name:"bastionbuilder:fast/un/ramp/r0_gr"}
setblock ~7 ~11 ~15 redstone_block
fill ~7 ~10 ~15 ~7 ~11 ~15 air
