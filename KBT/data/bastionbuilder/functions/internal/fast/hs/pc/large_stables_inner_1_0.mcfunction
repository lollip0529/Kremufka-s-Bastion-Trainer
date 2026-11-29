fill ~1 ~2 ~ ~9 ~5 ~7 blackstone replace gilded_blackstone
setblock ~ ~3 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:-1,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_1_0"}
execute positioned ~ ~3 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~4 ~2 redstone_block
fill ~ ~3 ~2 ~ ~4 ~2 air
execute positioned ~6 ~1 ~3 run function bastionbuilder:internal/place/mobs/hoglin
