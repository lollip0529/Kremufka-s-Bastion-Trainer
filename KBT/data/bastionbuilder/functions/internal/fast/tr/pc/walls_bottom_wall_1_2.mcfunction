fill ~-4 ~2 ~-23 ~ ~7 ~-11 blackstone replace gilded_blackstone
setblock ~-4 ~4 ~-18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_1_2"}
execute positioned ~-4 ~4 ~-18 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~5 ~-18 redstone_block
fill ~-4 ~4 ~-18 ~-4 ~5 ~-18 air
execute positioned ~-1 ~6 ~-3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~6 ~-5 run function bastionbuilder:internal/place/mobs/piglin
