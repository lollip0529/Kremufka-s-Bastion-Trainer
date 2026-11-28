fill ~-13 ~ ~-14 ~ ~5 ~ blackstone replace gilded_blackstone
setblock ~-12 ~ ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-8,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_stairs_1_mirrored_2"}
execute positioned ~-12 ~ ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-12 ~1 ~-6 redstone_block
fill ~-12 ~ ~-6 ~-12 ~1 ~-6 air
