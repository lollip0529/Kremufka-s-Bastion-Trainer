setblock ~ ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:-4,name:"bastionbuilder:fast/tr/p/walls_mid_wall_2_3"}
setblock ~ ~6 ~ redstone_block
setblock ~2 ~5 ~-2 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:-5,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_2_3"}
execute positioned ~2 ~5 ~-2 run function bastionbuilder:internal/fast/seed_sb
setblock ~2 ~6 ~-2 redstone_block
fill ~2 ~5 ~-2 ~2 ~6 ~-2 air
execute positioned ~16 ~11 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~22 ~11 ~-1 run function bastionbuilder:internal/place/mobs/piglin
