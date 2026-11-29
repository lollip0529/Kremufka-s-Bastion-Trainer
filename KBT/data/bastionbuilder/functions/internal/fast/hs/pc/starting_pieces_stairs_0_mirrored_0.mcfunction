fill ~1 ~ ~1 ~14 ~5 ~15 blackstone replace gilded_blackstone
setblock ~2 ~ ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_0_mirrored_0"}
execute positioned ~2 ~ ~9 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~1 ~9 redstone_block
fill ~2 ~ ~9 ~2 ~1 ~9 air
