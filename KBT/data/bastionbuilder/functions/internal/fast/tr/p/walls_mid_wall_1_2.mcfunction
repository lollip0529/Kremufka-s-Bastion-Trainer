setblock ~-4 ~ ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/p/walls_mid_wall_1_2"}
setblock ~-4 ~1 ~-22 redstone_block
setblock ~-4 ~ ~-19 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:5,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_1_2"}
execute positioned ~-4 ~ ~-19 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~1 ~-19 redstone_block
fill ~-4 ~ ~-19 ~-4 ~1 ~-19 air
execute positioned ~-1 ~7 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~7 ~-4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-2 ~11 ~-20 run function bastionbuilder:internal/place/mobs/piglin
