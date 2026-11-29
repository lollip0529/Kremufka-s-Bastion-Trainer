setblock ~-4 ~ ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/p/walls_mid_wall_2_2"}
setblock ~-4 ~1 ~-22 redstone_block
setblock ~-4 ~3 ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-3,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_2_2"}
execute positioned ~-4 ~3 ~-22 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~4 ~-22 redstone_block
fill ~-4 ~3 ~-22 ~-4 ~4 ~-22 air
execute positioned ~-1 ~11 ~-16 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~11 ~-22 run function bastionbuilder:internal/place/mobs/piglin
