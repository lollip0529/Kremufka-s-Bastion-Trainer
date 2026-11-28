data merge block ~6 ~1 ~-7 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute positioned ~3 ~2 ~-9 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~6 ~1 ~-7 run function bastionbuilder:internal/utils/chest_loot/mark_chest
