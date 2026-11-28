fill ~-9 ~2 ~-7 ~-1 ~5 ~ blackstone replace gilded_blackstone
setblock ~-13 ~3 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:-1,posZ:-7,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/large_stables_inner_1_2"}
execute positioned ~-13 ~3 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~-13 ~4 ~ redstone_block
fill ~-13 ~3 ~ ~-13 ~4 ~ air
execute positioned ~-6 ~1 ~-3 run function bastionbuilder:internal/place/mobs/hoglin
