setblock ~7 ~29 ~26 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-18,posZ:-23,name:"bastionbuilder:fast/tr/ex_1"}
setblock ~7 ~30 ~26 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:8,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_1"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
