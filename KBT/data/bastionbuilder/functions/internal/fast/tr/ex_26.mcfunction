setblock ~7 ~14 ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:-3,posZ:-2,name:"bastionbuilder:fast/tr/ex_26"}
setblock ~7 ~15 ~9 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_26"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
