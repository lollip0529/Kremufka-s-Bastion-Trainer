fill ~ ~ ~ ~8 ~5 ~14 blackstone replace gilded_blackstone
setblock ~1 ~1 ~6 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-1,posZ:-6,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_2_0"}
execute positioned ~1 ~1 ~6 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~2 ~6 redstone_block
fill ~1 ~1 ~6 ~1 ~2 ~6 air
