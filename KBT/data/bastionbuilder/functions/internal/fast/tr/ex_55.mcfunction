setblock ~7 ~29 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-18,posZ:-11,name:"bastionbuilder:fast/tr/ex_55"}
setblock ~7 ~30 ~14 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_55"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
