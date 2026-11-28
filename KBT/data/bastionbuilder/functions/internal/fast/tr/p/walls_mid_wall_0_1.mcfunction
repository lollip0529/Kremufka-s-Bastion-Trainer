setblock ~-23 ~5 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-5,posZ:0,name:"bastionbuilder:fast/tr/p/walls_mid_wall_0_1"}
setblock ~-23 ~6 ~ redstone_block
setblock ~-23 ~5 ~2 structure_block{mode:"LOAD",rotation:"NONE",posX:3,posY:-5,posZ:-2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_mid_wall_0_1"}
execute positioned ~-23 ~5 ~2 run function bastionbuilder:internal/fast/seed_sb
setblock ~-23 ~6 ~2 redstone_block
fill ~-23 ~5 ~2 ~-23 ~6 ~2 air
execute positioned ~-10 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-13 ~2 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-21 ~11 ~2 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-22 ~11 ~3 run function bastionbuilder:internal/utils/chest_loot/mark_chest
