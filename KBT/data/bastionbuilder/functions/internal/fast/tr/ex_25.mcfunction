setblock ~7 ~25 ~27 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-20,name:"bastionbuilder:fast/tr/ex_25"}
setblock ~7 ~26 ~27 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_25"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
