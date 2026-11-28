setblock ~ ~ ~ structure_block{mode:"LOAD",rotation:"NONE",name:"bastionbuilder:fast/tr/p/walls_bottom_wall_0_0"}
setblock ~ ~1 ~ redstone_block
setblock ~1 ~6 ~ structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-4,posZ:2,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_0_0"}
execute positioned ~1 ~6 ~ run function bastionbuilder:internal/fast/seed_sb
setblock ~1 ~7 ~ redstone_block
fill ~1 ~6 ~ ~1 ~7 ~ air
execute positioned ~2 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~2 ~6 ~22 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~3 ~6 ~2 run function bastionbuilder:internal/utils/chest_loot/mark_chest
