fill ~ ~ ~ ~13 ~5 ~15 blackstone replace gilded_blackstone
setblock ~ ~2 ~5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/starting_pieces_starting_stairs_4_0"}
execute positioned ~ ~2 ~5 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~3 ~5 redstone_block
fill ~ ~2 ~5 ~ ~3 ~5 air
