fill ~1 ~ ~ ~14 ~5 ~15 blackstone replace gilded_blackstone
setblock ~4 ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:-3,posY:0,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_4_mirrored_0"}
execute positioned ~4 ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~4 ~1 ~10 redstone_block
fill ~4 ~ ~10 ~4 ~1 ~10 air
