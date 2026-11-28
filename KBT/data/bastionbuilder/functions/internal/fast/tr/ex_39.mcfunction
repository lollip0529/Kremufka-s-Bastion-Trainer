setblock ~7 ~29 ~27 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-18,posZ:-20,name:"bastionbuilder:fast/tr/ex_39"}
setblock ~7 ~30 ~27 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_39"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
