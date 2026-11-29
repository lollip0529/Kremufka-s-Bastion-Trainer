setblock ~7 ~29 ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-18,posZ:-2,name:"bastionbuilder:fast/tr/ex_54"}
setblock ~7 ~30 ~9 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:6,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_54"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
