setblock ~-4 ~ ~-23 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_2_2"}
setblock ~-4 ~1 ~-23 redstone_block
setblock ~-4 ~4 ~-10 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-13,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_2_2"}
execute positioned ~-4 ~4 ~-10 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~5 ~-10 redstone_block
fill ~-4 ~4 ~-10 ~-4 ~5 ~-10 air
execute positioned ~-1 ~6 ~-6 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~6 ~-20 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-2 ~6 ~-15 run function bastionbuilder:internal/place/mobs/piglin
