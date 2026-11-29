fill ~ ~ ~ ~10 ~5 ~14 blackstone replace gilded_blackstone
setblock ~1 ~2 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-2,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_0_0"}
execute positioned ~1 ~2 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~3 ~1 redstone_block
fill ~1 ~2 ~1 ~1 ~3 ~1 air
