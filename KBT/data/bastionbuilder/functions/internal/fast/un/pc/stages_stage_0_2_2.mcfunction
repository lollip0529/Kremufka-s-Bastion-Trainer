data merge block ~-1 ~4 ~-6 {Items:[],LootTable:"minecraft:chests/bastion_other"}
setblock ~-7 ~4 ~-6 air
execute positioned ~-2 ~4 ~-4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute positioned ~-4 ~4 ~-1 run function bastionbuilder:internal/place/mobs/piglin
execute positioned ~-7 ~4 ~-6 run function bastionbuilder:internal/place/blocks/gold
execute positioned ~-1 ~4 ~-6 run function bastionbuilder:internal/utils/chest_loot/mark_chest
