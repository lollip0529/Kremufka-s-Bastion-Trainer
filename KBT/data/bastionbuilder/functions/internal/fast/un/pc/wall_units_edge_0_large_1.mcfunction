fill ~-8 ~ ~ ~-4 ~ ~3 blackstone replace gilded_blackstone
setblock ~-8 ~ ~5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/un/pg/wall_units_edge_0_large_1"}
execute positioned ~-8 ~ ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~-8 ~1 ~5 redstone_block
fill ~-8 ~ ~5 ~-8 ~1 ~5 polished_blackstone_bricks
