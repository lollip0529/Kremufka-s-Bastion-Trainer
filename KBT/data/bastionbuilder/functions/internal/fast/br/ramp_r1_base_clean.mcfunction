data merge block ~7 ~17 ~7 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~8 {Items:[],LootTable:"minecraft:chests/bastion_other"}
data merge block ~7 ~17 ~12 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~-2 ~19 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-19,posZ:0,name:"bastionbuilder:fast/br/ramp/r1_ar"}
setblock ~-2 ~20 ~ redstone_block
setblock ~ ~4 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-2,posY:-4,posZ:-2,name:"bastionbuilder:fast/br/ramp/r1_gr"}
setblock ~ ~5 ~2 redstone_block
fill ~ ~4 ~2 ~ ~5 ~2 air
