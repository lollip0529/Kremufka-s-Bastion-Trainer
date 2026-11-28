setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_1_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~4 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:11,posY:-2,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_1_3"}
execute positioned ~ ~4 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~-4 redstone_block
fill ~ ~4 ~-4 ~ ~5 ~-4 air
execute positioned ~3 ~6 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~5 ~6 ~-1 run function bastionbuilder:internal/place/mobs/piglin
