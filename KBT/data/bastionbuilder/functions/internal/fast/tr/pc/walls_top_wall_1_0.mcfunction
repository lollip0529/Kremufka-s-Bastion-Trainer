fill ~ ~ ~1 ~4 ~12 ~23 blackstone replace gilded_blackstone
setblock ~ ~4 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-14,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_1_0"}
execute positioned ~ ~4 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~15 redstone_block
fill ~ ~4 ~15 ~ ~5 ~15 air
execute positioned ~2 ~5 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~5 ~5 run function bastionbuilder:internal/place/mobs/piglin
