setblock ~ ~ ~4 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/tr/p/walls_mid_wall_1_0"}
setblock ~ ~1 ~4 redstone_block
setblock ~ ~ ~9 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:5,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_1_0"}
execute positioned ~ ~ ~9 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~1 ~9 redstone_block
fill ~ ~ ~9 ~ ~1 ~9 air
execute positioned ~1 ~7 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~1 ~7 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~11 ~20 run function bastionbuilder:internal/place/mobs/piglin
