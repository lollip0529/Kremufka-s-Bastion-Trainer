fill ~-4 ~14 ~ ~-2 ~15 ~3 blackstone replace gilded_blackstone
setblock ~-4 ~6 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:8,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_bottom_corner_0_1"}
execute positioned ~-4 ~6 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~7 ~1 redstone_block
fill ~-4 ~6 ~1 ~-4 ~7 ~1 air
