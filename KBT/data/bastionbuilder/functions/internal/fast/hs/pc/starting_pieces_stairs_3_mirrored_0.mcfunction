fill ~1 ~ ~ ~14 ~5 ~15 blackstone replace gilded_blackstone
setblock ~5 ~ ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:-4,posY:0,posZ:-15,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_3_mirrored_0"}
execute positioned ~5 ~ ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~5 ~1 ~15 redstone_block
fill ~5 ~ ~15 ~5 ~1 ~15 air
