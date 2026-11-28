setblock ~ ~7 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-7,posZ:-4,name:"bastionbuilder:fast/tr/p/walls_top_wall_1_3"}
setblock ~ ~8 ~ redstone_block
setblock ~ ~8 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:1,posY:-8,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_top_wall_1_3"}
execute positioned ~ ~8 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~9 ~-4 redstone_block
fill ~ ~8 ~-4 ~ ~9 ~-4 air
execute positioned ~3 ~5 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~5 ~5 ~-2 run function bastionbuilder:internal/place/mobs/piglin
