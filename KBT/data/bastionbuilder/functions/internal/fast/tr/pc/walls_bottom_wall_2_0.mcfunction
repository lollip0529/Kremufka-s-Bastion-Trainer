fill ~ ~4 ~7 ~4 ~15 ~23 blackstone replace gilded_blackstone
setblock ~1 ~6 ~23 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-2,posZ:-16,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_2_0"}
execute positioned ~1 ~6 ~23 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~7 ~23 redstone_block
fill ~1 ~6 ~23 ~1 ~7 ~23 air
execute positioned ~1 ~6 ~6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~6 ~20 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~6 ~15 run function bastionbuilder:internal/place/mobs/piglin
