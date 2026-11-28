setblock ~7 ~25 ~26 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-19,name:"bastionbuilder:fast/tr/ex_93"}
setblock ~7 ~26 ~26 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:11,posY:25,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_93"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
