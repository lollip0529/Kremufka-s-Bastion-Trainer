fill ~-1 ~5 ~-3 ~-1 ~6 ~ blackstone replace gilded_blackstone
setblock ~-4 ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:5,posZ:1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_middle_corner_1_2"}
execute positioned ~-4 ~ ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~-4 redstone_block
fill ~-4 ~ ~-4 ~-4 ~1 ~-4 air
