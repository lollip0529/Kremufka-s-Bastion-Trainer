fill ~-4 ~4 ~ ~ ~12 ~4 blackstone replace gilded_blackstone
setblock ~-3 ~5 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_0_1"}
execute positioned ~-3 ~5 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-3 ~6 ~2 redstone_block
fill ~-3 ~5 ~2 ~-3 ~6 ~2 air
