setblock ~7 ~34 ~14 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-13,posZ:-7,name:"bastionbuilder:fast/tr/ex_78"}
setblock ~7 ~35 ~14 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:17,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_78"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
