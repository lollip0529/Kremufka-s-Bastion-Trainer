setblock ~7 ~25 ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-14,posZ:-6,name:"bastionbuilder:fast/tr/ex_40"}
setblock ~7 ~26 ~9 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:8,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_40"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
