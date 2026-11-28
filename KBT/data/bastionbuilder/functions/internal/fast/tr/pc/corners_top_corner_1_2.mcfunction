fill ~-4 ~13 ~-3 ~ ~14 ~ blackstone replace gilded_blackstone
setblock ~-4 ~1 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:12,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_2"}
execute positioned ~-4 ~1 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~2 ~ redstone_block
fill ~-4 ~1 ~ ~-4 ~2 ~ air
