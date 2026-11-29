setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_2_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~4 ~-3 structure_block{mode:"LOAD",rotation:"NONE",posX:7,posY:0,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_2_3"}
execute positioned ~ ~4 ~-3 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~5 ~-3 redstone_block
fill ~ ~4 ~-3 ~ ~5 ~-3 air
execute positioned ~6 ~6 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~20 ~6 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~15 ~6 ~-2 run function bastionbuilder:internal/place/mobs/piglin
