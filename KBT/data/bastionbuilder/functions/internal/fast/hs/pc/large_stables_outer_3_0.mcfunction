fill ~ ~ ~2 ~3 ~5 ~4 blackstone replace gilded_blackstone
setblock ~ ~3 ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_outer_3_0"}
execute positioned ~ ~3 ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~4 redstone_block
fill ~ ~3 ~4 ~ ~4 ~4 air
