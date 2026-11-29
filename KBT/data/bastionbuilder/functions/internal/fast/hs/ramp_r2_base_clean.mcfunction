data merge block ~3 ~13 ~9 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~12 ~3 ~13 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/hs/ramp/r2_ar"}
setblock ~ ~1 ~1 redstone_block
setblock ~ ~14 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-15,name:"bastionbuilder:fast/hs/ramp/r2_gr"}
setblock ~ ~15 ~15 redstone_block
fill ~ ~14 ~15 ~ ~15 ~15 air
