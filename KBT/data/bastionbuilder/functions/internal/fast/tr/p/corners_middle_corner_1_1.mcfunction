setblock ~-4 ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:0,name:"bastionbuilder:fast/tr/p/corners_middle_corner_1_1"}
setblock ~-4 ~6 ~ redstone_block
setblock ~-4 ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:5,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_1_1"}
execute positioned ~-4 ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~4 redstone_block
fill ~-4 ~ ~4 ~-4 ~1 ~4 air
