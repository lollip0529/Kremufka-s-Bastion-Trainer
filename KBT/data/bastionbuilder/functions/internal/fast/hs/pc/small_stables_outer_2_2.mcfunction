fill ~-9 ~ ~-7 ~-1 ~5 ~ blackstone replace gilded_blackstone
setblock ~-9 ~2 ~-5 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_2_2"}
execute positioned ~-9 ~2 ~-5 run function bastionbuilder:internal/fast/seed_sb
setblock ~-9 ~3 ~-5 redstone_block
fill ~-9 ~2 ~-5 ~-9 ~3 ~-5 air
execute positioned ~-6 ~1 ~-2 run function bastionbuilder:internal/place/mobs/hoglin
