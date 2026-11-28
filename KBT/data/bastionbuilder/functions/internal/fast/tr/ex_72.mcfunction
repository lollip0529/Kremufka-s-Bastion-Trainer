setblock ~7 ~34 ~25 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-23,posZ:-18,name:"bastionbuilder:fast/tr/ex_72"}
setblock ~7 ~35 ~25 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:14,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_72"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
