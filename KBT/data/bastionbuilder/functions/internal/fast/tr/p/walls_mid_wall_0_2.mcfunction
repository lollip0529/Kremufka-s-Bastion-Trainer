setblock ~-4 ~ ~-22 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-1,name:"bastionbuilder:fast/tr/p/walls_mid_wall_0_2"}
setblock ~-4 ~1 ~-22 redstone_block
setblock ~-4 ~2 ~-10 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-2,posZ:-10,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_0_2"}
execute positioned ~-4 ~2 ~-10 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~3 ~-10 redstone_block
fill ~-4 ~2 ~-10 ~-4 ~3 ~-10 air
execute positioned ~-1 ~2 ~-10 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-1 ~2 ~-13 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-2 ~11 ~-21 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-3 ~11 ~-22 run function bastionbuilder:internal/utils/chest_loot/mark_chest
