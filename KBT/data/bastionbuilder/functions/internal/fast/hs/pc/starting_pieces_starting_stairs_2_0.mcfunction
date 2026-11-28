fill ~ ~ ~ ~8 ~5 ~14 blackstone replace gilded_blackstone
setblock ~1 ~4 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-4,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_2_0"}
execute positioned ~1 ~4 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~5 ~ redstone_block
fill ~1 ~4 ~ ~1 ~5 ~ air
