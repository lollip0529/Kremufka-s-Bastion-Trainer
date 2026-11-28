fill ~2 ~14 ~-3 ~4 ~15 ~ blackstone replace gilded_blackstone
setblock ~1 ~12 ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:2,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_bottom_corner_0_3"}
execute positioned ~1 ~12 ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~13 ~-3 redstone_block
fill ~1 ~12 ~-3 ~1 ~13 ~-3 air
