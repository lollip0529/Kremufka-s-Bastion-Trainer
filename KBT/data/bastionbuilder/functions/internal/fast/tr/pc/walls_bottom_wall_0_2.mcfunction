data merge block ~-3 ~6 ~-2 {Items:[],LootTable:"minecraft:chests/bastion_other"}
fill ~-4 ~2 ~-23 ~ ~12 ~-2 blackstone replace gilded_blackstone
setblock ~-4 ~3 ~-18 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:-1,posZ:-5,integrity:0.01f,name:"bastionbuilder:fast/tr/pg/walls_bottom_wall_0_2"}
execute positioned ~-4 ~3 ~-18 run function bastionbuilder:internal/fast/seed_sb
setblock ~-4 ~4 ~-18 redstone_block
fill ~-4 ~3 ~-18 ~-4 ~4 ~-18 air
execute positioned ~-2 ~6 ~-3 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-2 ~6 ~-22 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-3 ~6 ~-2 run function bastionbuilder:internal/utils/chest_loot/mark_chest
