setblock ~ ~5 ~-1 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:-3,name:"bastionbuilder:fast/tr/p/walls_mid_wall_0_3"}
setblock ~ ~6 ~-1 redstone_block
setblock ~1 ~10 ~-4 structure_block{mode:"LOAD",rotation:"NONE",posX:4,posY:-10,posZ:0,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_0_3"}
execute positioned ~1 ~10 ~-4 run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~11 ~-4 redstone_block
fill ~1 ~10 ~-4 ~1 ~11 ~-4 air
execute positioned ~10 ~2 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~13 ~2 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~21 ~11 ~-2 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~22 ~11 ~-3 run function bastionbuilder:internal/utils/chest_loot/mark_chest
