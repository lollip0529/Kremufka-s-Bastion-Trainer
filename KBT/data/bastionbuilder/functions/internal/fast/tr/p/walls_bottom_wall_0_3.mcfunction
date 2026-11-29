setblock ~ ~ ~-4 structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_0_3"}
setblock ~ ~1 ~-4 redstone_block
setblock ~ ~6 ~-1 structure_block{mode:"LOAD",rotation:"NONE",posX:2,posY:-4,posZ:-3,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_0_3"}
execute positioned ~ ~6 ~-1 run function bastionbuilder:internal/fast/seed_sb
setblock ~ ~7 ~-1 redstone_block
fill ~ ~6 ~-1 ~ ~7 ~-1 air
execute positioned ~3 ~6 ~-2 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~22 ~6 ~-2 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~2 ~6 ~-3 run function bastionbuilder:internal/utils/chest_loot/mark_chest
