# Gilding is still in place. Replay the chest, spawn, gold and block resets in slot order.
execute if score #last_tr_6 kbt.settings matches 0 run fill ~2 ~31 ~2 ~2 ~32 ~2 air
execute if score #last_tr_6 kbt.settings matches 1 run fill ~2 ~31 ~6 ~2 ~32 ~6 air
execute if score #last_tr_7 kbt.settings matches 0 run fill ~2 ~31 ~8 ~2 ~32 ~8 air
execute if score #last_tr_7 kbt.settings matches 1 run fill ~2 ~35 ~22 ~2 ~36 ~22 air
execute if score #last_tr_7 kbt.settings matches 1 positioned ~4 ~36 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_7 kbt.settings matches 1 positioned ~4 ~36 ~12 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_8 kbt.settings matches 0 run fill ~2 ~32 ~31 ~2 ~33 ~31 air
execute if score #last_tr_8 kbt.settings matches 1 run fill ~2 ~31 ~32 ~2 ~32 ~32 air
execute if score #last_tr_13 kbt.settings matches 0 run fill ~8 ~31 ~31 ~8 ~32 ~31 air
execute if score #last_tr_13 kbt.settings matches 1 run fill ~7 ~39 ~31 ~7 ~40 ~31 air
execute if score #last_tr_13 kbt.settings matches 1 positioned ~10 ~36 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_13 kbt.settings matches 1 positioned ~12 ~36 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_20 kbt.settings matches 0 run fill ~31 ~31 ~2 ~31 ~32 ~2 air
execute if score #last_tr_20 kbt.settings matches 1 run fill ~31 ~34 ~3 ~31 ~35 ~3 air
execute if score #last_tr_21 kbt.settings matches 0 run fill ~31 ~34 ~23 ~31 ~35 ~23 air
execute if score #last_tr_21 kbt.settings matches 0 positioned ~33 ~36 ~27 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_21 kbt.settings matches 0 positioned ~33 ~36 ~25 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_21 kbt.settings matches 1 run fill ~31 ~31 ~8 ~31 ~32 ~8 air
execute if score #last_tr_22 kbt.settings matches 0 run fill ~31 ~34 ~32 ~31 ~35 ~32 air
execute if score #last_tr_22 kbt.settings matches 1 run fill ~31 ~32 ~35 ~31 ~33 ~35 air
execute if score #last_tr_3 kbt.settings matches 0 run fill ~2 ~16 ~6 ~2 ~17 ~6 air
execute if score #last_tr_3 kbt.settings matches 1 run fill ~3 ~21 ~4 ~3 ~22 ~4 air
execute if score #last_tr_4 kbt.settings matches 0 run fill ~2 ~16 ~11 ~2 ~17 ~11 air
execute if score #last_tr_4 kbt.settings matches 0 positioned ~3 ~27 ~23 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 0 positioned ~3 ~27 ~29 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 1 run fill ~2 ~16 ~16 ~2 ~17 ~16 air
execute if score #last_tr_4 kbt.settings matches 1 positioned ~3 ~23 ~8 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 1 positioned ~3 ~23 ~11 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 1 positioned ~4 ~27 ~27 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 2 run data merge block ~5 ~27 ~29 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_4 kbt.settings matches 2 run fill ~2 ~16 ~12 ~2 ~17 ~12 air
execute if score #last_tr_4 kbt.settings matches 2 positioned ~3 ~18 ~17 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 2 positioned ~3 ~18 ~20 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_4 kbt.settings matches 2 positioned ~4 ~27 ~28 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_4 kbt.settings matches 2 positioned ~5 ~27 ~29 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_5 kbt.settings matches 0 run fill ~2 ~16 ~31 ~2 ~17 ~31 air
execute if score #last_tr_5 kbt.settings matches 1 run fill ~2 ~29 ~32 ~2 ~30 ~32 air
execute if score #last_tr_12 kbt.settings matches 0 run data merge block ~29 ~27 ~32 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_12 kbt.settings matches 0 run fill ~8 ~26 ~31 ~8 ~27 ~31 air
execute if score #last_tr_12 kbt.settings matches 0 positioned ~17 ~18 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 0 positioned ~20 ~18 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 0 positioned ~28 ~27 ~33 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_12 kbt.settings matches 0 positioned ~29 ~27 ~32 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_12 kbt.settings matches 1 run fill ~9 ~21 ~33 ~9 ~22 ~33 air
execute if score #last_tr_12 kbt.settings matches 1 positioned ~23 ~27 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 1 positioned ~29 ~27 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 2 run fill ~8 ~22 ~35 ~8 ~23 ~35 air
execute if score #last_tr_12 kbt.settings matches 2 positioned ~8 ~23 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 2 positioned ~11 ~23 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_12 kbt.settings matches 2 positioned ~27 ~27 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 0 run data merge block ~8 ~27 ~5 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_11 kbt.settings matches 0 run fill ~7 ~21 ~4 ~7 ~22 ~4 air
execute if score #last_tr_11 kbt.settings matches 0 positioned ~20 ~18 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 0 positioned ~17 ~18 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 0 positioned ~9 ~27 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_11 kbt.settings matches 0 positioned ~8 ~27 ~5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_11 kbt.settings matches 1 run fill ~7 ~25 ~3 ~7 ~26 ~3 air
execute if score #last_tr_11 kbt.settings matches 1 positioned ~29 ~23 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 1 positioned ~26 ~23 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 1 positioned ~10 ~27 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 2 run fill ~7 ~21 ~4 ~7 ~22 ~4 air
execute if score #last_tr_11 kbt.settings matches 2 positioned ~14 ~27 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_11 kbt.settings matches 2 positioned ~8 ~27 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_17 kbt.settings matches 0 run fill ~31 ~16 ~2 ~31 ~17 ~2 air
execute if score #last_tr_17 kbt.settings matches 1 run fill ~31 ~21 ~3 ~31 ~22 ~3 air
execute if score #last_tr_18 kbt.settings matches 0 run data merge block ~32 ~27 ~8 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_18 kbt.settings matches 0 run fill ~31 ~18 ~20 ~31 ~19 ~20 air
execute if score #last_tr_18 kbt.settings matches 0 positioned ~34 ~18 ~20 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 0 positioned ~34 ~18 ~17 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 0 positioned ~33 ~27 ~9 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_18 kbt.settings matches 0 positioned ~32 ~27 ~8 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_18 kbt.settings matches 1 run fill ~31 ~16 ~11 ~31 ~17 ~11 air
execute if score #last_tr_18 kbt.settings matches 1 positioned ~34 ~23 ~29 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 1 positioned ~34 ~23 ~26 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 1 positioned ~33 ~27 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 2 run fill ~31 ~19 ~8 ~31 ~20 ~8 air
execute if score #last_tr_18 kbt.settings matches 2 positioned ~34 ~27 ~14 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_18 kbt.settings matches 2 positioned ~34 ~27 ~8 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_19 kbt.settings matches 0 run fill ~31 ~29 ~33 ~31 ~30 ~33 air
execute if score #last_tr_19 kbt.settings matches 1 run fill ~31 ~16 ~35 ~31 ~17 ~35 air
execute if score #last_tr_0 kbt.settings matches 0 run fill ~3 ~12 ~3 ~3 ~13 ~3 air
execute if score #last_tr_1 kbt.settings matches 0 run data merge block ~5 ~6 ~9 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_1 kbt.settings matches 0 run fill ~3 ~6 ~7 ~3 ~7 ~7 air
execute if score #last_tr_1 kbt.settings matches 0 positioned ~4 ~6 ~10 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_1 kbt.settings matches 0 positioned ~4 ~6 ~29 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 0 positioned ~5 ~6 ~9 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_1 kbt.settings matches 1 run fill ~3 ~6 ~30 ~3 ~7 ~30 air
execute if score #last_tr_1 kbt.settings matches 1 positioned ~3 ~6 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 1 positioned ~3 ~6 ~27 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 1 positioned ~4 ~6 ~22 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 2 run fill ~3 ~6 ~7 ~3 ~7 ~7 air
execute if score #last_tr_1 kbt.settings matches 2 positioned ~4 ~6 ~11 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 2 positioned ~4 ~6 ~27 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 3 run fill ~2 ~2 ~22 ~2 ~3 ~22 air
execute if score #last_tr_1 kbt.settings matches 3 positioned ~3 ~6 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_1 kbt.settings matches 3 positioned ~3 ~6 ~12 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_2 kbt.settings matches 1 run fill ~2 ~2 ~33 ~2 ~3 ~33 air
execute if score #last_tr_10 kbt.settings matches 0 run fill ~7 ~4 ~32 ~7 ~5 ~32 air
execute if score #last_tr_10 kbt.settings matches 0 positioned ~11 ~6 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 0 positioned ~27 ~6 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 1 run fill ~7 ~4 ~31 ~7 ~5 ~31 air
execute if score #last_tr_10 kbt.settings matches 1 positioned ~10 ~6 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 1 positioned ~12 ~6 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 2 run data merge block ~9 ~6 ~32 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_10 kbt.settings matches 2 run fill ~7 ~6 ~34 ~7 ~7 ~34 air
execute if score #last_tr_10 kbt.settings matches 2 positioned ~10 ~6 ~33 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_10 kbt.settings matches 2 positioned ~29 ~6 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 2 positioned ~9 ~6 ~32 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_10 kbt.settings matches 3 run fill ~7 ~4 ~32 ~7 ~5 ~32 air
execute if score #last_tr_10 kbt.settings matches 3 positioned ~13 ~6 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 3 positioned ~27 ~6 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_10 kbt.settings matches 3 positioned ~22 ~6 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 0 run fill ~7 ~6 ~3 ~7 ~7 ~3 air
execute if score #last_tr_9 kbt.settings matches 0 positioned ~27 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 0 positioned ~25 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 1 run fill ~7 ~6 ~3 ~7 ~7 ~3 air
execute if score #last_tr_9 kbt.settings matches 1 positioned ~24 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 1 positioned ~10 ~6 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 1 positioned ~15 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 2 run data merge block ~28 ~6 ~5 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_9 kbt.settings matches 2 run fill ~7 ~6 ~3 ~7 ~7 ~3 air
execute if score #last_tr_9 kbt.settings matches 2 positioned ~27 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_9 kbt.settings matches 2 positioned ~8 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 2 positioned ~28 ~6 ~5 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_9 kbt.settings matches 3 run fill ~7 ~6 ~4 ~7 ~7 ~4 air
execute if score #last_tr_9 kbt.settings matches 3 positioned ~26 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_9 kbt.settings matches 3 positioned ~10 ~6 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_14 kbt.settings matches 0 run fill ~31 ~6 ~4 ~31 ~7 ~4 air
execute if score #last_tr_15 kbt.settings matches 0 run data merge block ~32 ~6 ~28 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #last_tr_15 kbt.settings matches 0 run fill ~31 ~3 ~12 ~31 ~4 ~12 air
execute if score #last_tr_15 kbt.settings matches 0 positioned ~33 ~6 ~27 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_tr_15 kbt.settings matches 0 positioned ~33 ~6 ~8 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 0 positioned ~32 ~6 ~28 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_tr_15 kbt.settings matches 1 run fill ~31 ~4 ~20 ~31 ~5 ~20 air
execute if score #last_tr_15 kbt.settings matches 1 positioned ~33 ~6 ~26 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 1 positioned ~33 ~6 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 2 run fill ~31 ~4 ~12 ~31 ~5 ~12 air
execute if score #last_tr_15 kbt.settings matches 2 positioned ~34 ~6 ~27 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 2 positioned ~34 ~6 ~25 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 3 run fill ~31 ~4 ~20 ~31 ~5 ~20 air
execute if score #last_tr_15 kbt.settings matches 3 positioned ~34 ~6 ~24 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 3 positioned ~34 ~6 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_15 kbt.settings matches 3 positioned ~33 ~6 ~15 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_tr_16 kbt.settings matches 0 run fill ~31 ~6 ~32 ~31 ~7 ~32 air
scoreboard players operation #bb_ov_rng bastion.temp = #bb_tr_ext_start bastion.temp
