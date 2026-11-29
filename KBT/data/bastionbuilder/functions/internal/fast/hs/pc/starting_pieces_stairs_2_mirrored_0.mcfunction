fill ~6 ~ ~1 ~14 ~5 ~15 blackstone replace gilded_blackstone
setblock ~2 ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_2_mirrored_0"}
execute positioned ~2 ~ ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~1 ~1 redstone_block
fill ~2 ~ ~1 ~2 ~1 ~1 air
