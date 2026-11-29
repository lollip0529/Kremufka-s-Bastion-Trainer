setblock ~-23 ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_2_1"}
setblock ~-23 ~1 ~ redstone_block
setblock ~-23 ~6 ~1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-1,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_2_1"}
execute positioned ~-23 ~6 ~1 run function bastionbuilder:internal/fast/seed_sb
setblock ~-23 ~7 ~1 redstone_block
fill ~-23 ~6 ~1 ~-23 ~7 ~1 air
execute positioned ~-6 ~6 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-20 ~6 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-15 ~6 ~2 run function bastionbuilder:internal/place/mobs/piglin
