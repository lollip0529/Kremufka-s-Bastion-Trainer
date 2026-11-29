fill ~ ~14 ~2 ~3 ~15 ~4 blackstone replace gilded_blackstone
setblock ~ ~6 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:8,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/corners_bottom_corner_0_0"}
execute positioned ~ ~6 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~7 ~2 redstone_block
fill ~ ~6 ~2 ~ ~7 ~2 air
