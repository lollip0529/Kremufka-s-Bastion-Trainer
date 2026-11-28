fill ~ ~ ~ ~13 ~5 ~14 blackstone replace gilded_blackstone
setblock ~ ~1 ~7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_1_0_0"}
execute positioned ~ ~1 ~7 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~2 ~7 redstone_block
fill ~ ~1 ~7 ~ ~2 ~7 air
