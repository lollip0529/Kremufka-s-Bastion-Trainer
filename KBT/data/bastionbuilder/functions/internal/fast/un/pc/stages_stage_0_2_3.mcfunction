data merge block ~6 ~4 ~-1 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~6 ~4 ~-7 air
execute positioned ~4 ~4 ~-2 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~1 ~4 ~-4 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~6 ~4 ~-7 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~6 ~4 ~-1 run function bastionbuilder:internal/utils/chest_loot/mark_chest
