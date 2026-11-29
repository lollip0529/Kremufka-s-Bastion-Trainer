setblock ~ ~ ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-9,name:"bastionbuilder:fast/tr/p/walls_mid_wall_2_0"}
setblock ~ ~1 ~9 redstone_block
setblock ~ ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:5,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_2_0"}
execute positioned ~ ~ ~4 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~4 redstone_block
fill ~ ~ ~4 ~ ~1 ~4 air
execute positioned ~1 ~11 ~16 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~11 ~22 run function bastionbuilder:internal/place/mobs/piglin
