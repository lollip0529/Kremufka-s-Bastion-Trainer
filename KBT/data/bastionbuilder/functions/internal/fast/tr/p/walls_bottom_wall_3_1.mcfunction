setblock ~-23 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_3_1"}
setblock ~-23 ~1 ~ redstone_block
setblock ~-23 ~6 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_3_1"}
execute positioned ~-23 ~6 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-23 ~7 ~2 redstone_block
fill ~-23 ~6 ~2 ~-23 ~7 ~2 air
execute positioned ~-4 ~6 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-20 ~6 ~2 run function bastionbuilder:internal/place/mobs/piglin
