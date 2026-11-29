fill ~ ~ ~ ~13 ~5 ~15 blackstone replace gilded_blackstone
setblock ~1 ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:0,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_2_3_0"}
execute positioned ~1 ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~1 ~4 redstone_block
fill ~1 ~ ~4 ~1 ~1 ~4 air
