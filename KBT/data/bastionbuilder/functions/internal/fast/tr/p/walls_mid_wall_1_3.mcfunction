setblock ~ ~5 ~-1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:-3,name:"bastionbuilder:fast/tr/p/walls_mid_wall_1_3"}
setblock ~ ~6 ~-1 redstone_block
setblock ~1 ~6 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:6,posY:-1,posZ:-4,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_1_3"}
execute positioned ~1 ~6 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~7 ~ redstone_block
fill ~1 ~6 ~ ~1 ~7 ~ air
execute positioned ~1 ~7 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~4 ~7 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~20 ~11 ~-2 run function bastionbuilder:internal/place/mobs/piglin
