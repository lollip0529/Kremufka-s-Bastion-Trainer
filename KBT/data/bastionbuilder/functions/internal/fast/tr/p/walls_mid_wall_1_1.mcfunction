setblock ~-23 ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:0,name:"bastionbuilder:fast/tr/p/walls_mid_wall_1_1"}
setblock ~-23 ~6 ~ redstone_block
setblock ~-23 ~9 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:-4,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_1_1"}
execute positioned ~-23 ~9 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-23 ~10 ~1 redstone_block
fill ~-23 ~9 ~1 ~-23 ~10 ~1 air
execute positioned ~-1 ~7 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-4 ~7 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-20 ~11 ~2 run function bastionbuilder:internal/place/mobs/piglin
