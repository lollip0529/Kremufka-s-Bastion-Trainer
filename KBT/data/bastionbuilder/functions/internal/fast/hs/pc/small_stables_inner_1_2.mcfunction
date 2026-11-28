setblock ~-8 ~1 ~-6 air
fill ~-9 ~ ~-7 ~-7 ~3 ~-2 blackstone replace gilded_blackstone
setblock ~-11 ~3 ~-6 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-3,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/hs/pg/small_stables_inner_1_2"}
execute positioned ~-11 ~3 ~-6 run function bastionbuilder:internal/fast/seed_sb
setblock ~-11 ~4 ~-6 redstone_block
fill ~-11 ~3 ~-6 ~-11 ~4 ~-6 air
execute positioned ~-5 ~1 ~-3 run function bastionbuilder:internal/place/mobs/hoglin
execute positioned ~-8 ~1 ~-6 run function bastionbuilder:internal/place/blocks/gold
