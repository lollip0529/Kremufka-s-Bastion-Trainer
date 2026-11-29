fill ~ ~ ~ ~13 ~5 ~14 blackstone replace gilded_blackstone
setblock ~9 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-9,posY:0,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_1_0"}
execute positioned ~9 ~ ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~9 ~1 ~ redstone_block
fill ~9 ~ ~ ~9 ~1 ~ air
