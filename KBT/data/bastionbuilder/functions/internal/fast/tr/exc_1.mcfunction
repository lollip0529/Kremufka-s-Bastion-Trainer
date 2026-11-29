fill ~9 ~12 ~7 ~30 ~43 ~30 blackstone replace gilded_blackstone
setblock ~2 ~4 ~32 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:8,posZ:-25,integrity:0.01f,name:"bastionbuilder:fast/tr/eg_1"}
execute positioned ~2 ~4 ~32 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~5 ~32 redstone_block
fill ~2 ~4 ~32 ~2 ~5 ~32 air
