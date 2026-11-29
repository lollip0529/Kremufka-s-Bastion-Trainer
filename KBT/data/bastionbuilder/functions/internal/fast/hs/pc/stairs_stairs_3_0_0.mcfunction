fill ~ ~ ~ ~13 ~5 ~14 blackstone replace gilded_blackstone
setblock ~ ~ ~10 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/stairs_stairs_3_0_0"}
execute positioned ~ ~ ~10 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~10 redstone_block
fill ~ ~ ~10 ~ ~1 ~10 air
