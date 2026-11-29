fill ~-4 ~4 ~-4 ~ ~14 ~ blackstone replace gilded_blackstone
setblock ~-4 ~3 ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:1,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_0_2"}
execute positioned ~-4 ~3 ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~4 ~-3 redstone_block
fill ~-4 ~3 ~-3 ~-4 ~4 ~-3 air
