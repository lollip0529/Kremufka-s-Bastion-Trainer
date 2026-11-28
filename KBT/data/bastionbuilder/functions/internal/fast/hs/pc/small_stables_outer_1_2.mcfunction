setblock ~-2 ~1 ~-1 air
fill ~-9 ~ ~-7 ~-7 ~3 ~-2 blackstone replace gilded_blackstone
setblock ~-11 ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_outer_1_2"}
execute positioned ~-11 ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~5 ~-4 redstone_block
fill ~-11 ~4 ~-4 ~-11 ~5 ~-4 air
execute positioned ~-2 ~1 ~-1 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-7 ~1 ~-4 run function bastionbuilder:internal/place/mobs/hoglin
