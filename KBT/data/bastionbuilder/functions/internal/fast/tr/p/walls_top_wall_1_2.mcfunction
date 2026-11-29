setblock ~-4 ~ ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/p/walls_top_wall_1_2"}
setblock ~-4 ~1 ~-22 redstone_block
setblock ~-4 ~3 ~-7 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:-16,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_1_2"}
execute positioned ~-4 ~3 ~-7 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~4 ~-7 redstone_block
fill ~-4 ~3 ~-7 ~-4 ~4 ~-7 air
execute positioned ~-2 ~5 ~-3 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-2 ~5 ~-5 run function bastionbuilder:internal/place/mobs/piglin
