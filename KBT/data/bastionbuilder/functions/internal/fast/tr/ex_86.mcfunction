setblock ~7 ~14 ~11 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/tr/ex_86"}
setblock ~7 ~15 ~11 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:11,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_86"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
