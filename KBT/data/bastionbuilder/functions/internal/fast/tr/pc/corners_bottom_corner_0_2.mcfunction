fill ~-3 ~14 ~-4 ~ ~15 ~-2 blackstone replace gilded_blackstone
setblock ~-4 ~2 ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:12,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_bottom_corner_0_2"}
execute positioned ~-4 ~2 ~-2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~3 ~-2 redstone_block
fill ~-4 ~2 ~-2 ~-4 ~3 ~-2 air
