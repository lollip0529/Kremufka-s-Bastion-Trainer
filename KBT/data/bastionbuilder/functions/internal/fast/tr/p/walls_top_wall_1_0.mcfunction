setblock ~ ~ ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/p/walls_top_wall_1_0"}
setblock ~ ~1 ~1 redstone_block
setblock ~ ~4 ~15 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-4,posZ:-14,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_1_0"}
execute positioned ~ ~4 ~15 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~15 redstone_block
fill ~ ~4 ~15 ~ ~5 ~15 air
execute positioned ~2 ~5 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~5 ~5 run function bastionbuilder:internal/place/mobs/piglin
