fill ~ ~13 ~ ~4 ~14 ~3 blackstone replace gilded_blackstone
setblock ~ ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:13,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_1_0"}
execute positioned ~ ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~4 redstone_block
fill ~ ~ ~4 ~ ~1 ~4 air
