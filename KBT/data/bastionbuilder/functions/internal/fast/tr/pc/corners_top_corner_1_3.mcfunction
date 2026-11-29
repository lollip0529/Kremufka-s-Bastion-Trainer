fill ~ ~13 ~-4 ~3 ~14 ~ blackstone replace gilded_blackstone
setblock ~ ~1 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:12,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_3"}
execute positioned ~ ~1 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~-4 redstone_block
fill ~ ~1 ~-4 ~ ~2 ~-4 air
