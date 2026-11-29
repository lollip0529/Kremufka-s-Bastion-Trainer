setblock ~7 ~21 ~19 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-10,posZ:-12,name:"bastionbuilder:fast/tr/ex_74"}
setblock ~7 ~22 ~19 redstone_block
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:5,posY:10,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_74"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
