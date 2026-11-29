setblock ~-4 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/corners_top_corner_1_1"}
setblock ~-4 ~1 ~ redstone_block
setblock ~-4 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:13,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_1"}
execute positioned ~-4 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~ redstone_block
fill ~-4 ~ ~ ~-4 ~1 ~ air
