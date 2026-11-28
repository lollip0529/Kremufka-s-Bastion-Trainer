setblock ~-4 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_bottom_corner_0_1"}
setblock ~-4 ~1 ~ redstone_block
setblock ~-4 ~6 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:8,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_bottom_corner_0_1"}
execute positioned ~-4 ~6 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~7 ~1 redstone_block
fill ~-4 ~6 ~1 ~-4 ~7 ~1 air
