setblock ~-4 ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/tr/p/corners_middle_corner_0_1"}
setblock ~-4 ~1 ~4 redstone_block
setblock ~-3 ~5 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_0_1"}
execute positioned ~-3 ~5 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-3 ~6 ~2 redstone_block
fill ~-3 ~5 ~2 ~-3 ~6 ~2 air
