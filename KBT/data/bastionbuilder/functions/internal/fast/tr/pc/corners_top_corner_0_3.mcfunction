fill ~ ~4 ~-4 ~4 ~14 ~ blackstone replace gilded_blackstone
setblock ~ ~ ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:4,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_top_corner_0_3"}
execute positioned ~ ~ ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~-3 redstone_block
fill ~ ~ ~-3 ~ ~1 ~-3 air
