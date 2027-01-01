# Gilding is still in place. Replay the chest, spawn, gold and block resets in slot order.
execute if score #last_hs_15 kbt.settings matches 0 run fill ~1 ~18 ~1 ~1 ~19 ~1 air
execute if score #last_hs_15 kbt.settings matches 0 positioned ~6 ~19 ~2 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_15 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~3 ~21 ~7 air
execute if score #last_hs_15 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~4 ~20 ~6 air
execute if score #last_hs_15 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~5 ~20 ~7 air
execute if score #last_hs_15 kbt.settings matches 1 run fill ~ ~20 ~4 ~ ~21 ~4 air
execute if score #last_hs_15 kbt.settings matches 1 positioned ~4 ~19 ~6 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_15 kbt.settings matches 2 run setblock ~2 ~19 ~1 air
execute if score #last_hs_15 kbt.settings matches 2 run fill ~ ~18 ~5 ~ ~19 ~5 air
execute if score #last_hs_15 kbt.settings matches 2 positioned ~2 ~19 ~1 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_15 kbt.settings matches 2 positioned ~7 ~19 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_15 kbt.settings matches 3 run fill ~ ~19 ~2 ~ ~20 ~2 air
execute if score #last_hs_15 kbt.settings matches 3 positioned ~6 ~19 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_15 kbt.settings matches 3 positioned ~7 ~19 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_16 kbt.settings matches 0 run fill ~ ~21 ~10 ~ ~22 ~10 air
execute if score #last_hs_16 kbt.settings matches 0 positioned ~6 ~19 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_16 kbt.settings matches 1 positioned ~6 ~19 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_16 kbt.settings matches 2 run data merge block ~1 ~19 ~13 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_16 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~3 ~19 ~14 air
execute if score #last_hs_16 kbt.settings matches 2 run fill ~ ~21 ~12 ~ ~22 ~12 air
execute if score #last_hs_16 kbt.settings matches 2 positioned ~3 ~19 ~11 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_16 kbt.settings matches 2 positioned ~3 ~19 ~14 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_16 kbt.settings matches 2 positioned ~1 ~19 ~13 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_16 kbt.settings matches 4 if score #run_floor kbt.settings matches 2 run setblock ~8 ~19 ~13 air
execute if score #last_hs_16 kbt.settings matches 4 positioned ~7 ~19 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_17 kbt.settings matches 0..2 run fill ~ ~18 ~26 ~ ~19 ~26 air
execute if score #last_hs_17 kbt.settings matches 3 run fill ~ ~20 ~21 ~ ~21 ~21 air
execute if score #last_hs_17 kbt.settings matches 4 run fill ~ ~18 ~26 ~ ~19 ~26 air
execute if score #last_hs_18 kbt.settings matches 0 run fill ~ ~20 ~36 ~ ~21 ~36 air
execute if score #last_hs_18 kbt.settings matches 0 positioned ~5 ~19 ~37 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_18 kbt.settings matches 1 run setblock ~8 ~19 ~38 air
execute if score #last_hs_18 kbt.settings matches 1 run fill ~ ~18 ~37 ~ ~19 ~37 air
execute if score #last_hs_18 kbt.settings matches 1 positioned ~5 ~19 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_18 kbt.settings matches 1 positioned ~8 ~19 ~38 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_18 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~4 ~21 ~34 air
execute if score #last_hs_18 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~4 ~21 ~35 air
execute if score #last_hs_18 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~6 ~21 ~34 air
execute if score #last_hs_18 kbt.settings matches 2 run fill ~ ~19 ~34 ~ ~20 ~34 air
execute if score #last_hs_18 kbt.settings matches 2 positioned ~5 ~19 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_18 kbt.settings matches 3 run data merge block ~3 ~19 ~38 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_18 kbt.settings matches 3 run fill ~1 ~18 ~33 ~1 ~19 ~33 air
execute if score #last_hs_18 kbt.settings matches 3 positioned ~4 ~19 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_18 kbt.settings matches 3 positioned ~6 ~19 ~36 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_18 kbt.settings matches 3 positioned ~7 ~19 ~34 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_18 kbt.settings matches 3 positioned ~3 ~19 ~38 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_19 kbt.settings matches 0 run fill ~ ~21 ~44 ~ ~22 ~44 air
execute if score #last_hs_19 kbt.settings matches 1 run setblock ~8 ~19 ~41 air
execute if score #last_hs_19 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~7 ~19 ~43 air
execute if score #last_hs_19 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~7 ~19 ~45 air
execute if score #last_hs_19 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~8 ~19 ~43 air
execute if score #last_hs_19 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~8 ~19 ~44 air
execute if score #last_hs_19 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~8 ~19 ~45 air
execute if score #last_hs_19 kbt.settings matches 1 run fill ~ ~21 ~42 ~ ~22 ~42 air
execute if score #last_hs_19 kbt.settings matches 1 positioned ~7 ~19 ~44 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_19 kbt.settings matches 1 positioned ~8 ~19 ~41 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_19 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~7 ~19 ~42 air
execute if score #last_hs_19 kbt.settings matches 3 positioned ~4 ~19 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_19 kbt.settings matches 3 positioned ~7 ~19 ~42 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_19 kbt.settings matches 4 positioned ~5 ~19 ~42 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_19 kbt.settings matches 4 positioned ~6 ~19 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_31 kbt.settings matches 0 run setblock ~21 ~19 ~6 air
execute if score #last_hs_31 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~21 ~19 ~2 air
execute if score #last_hs_31 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~21 ~19 ~3 air
execute if score #last_hs_31 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~21 ~19 ~4 air
execute if score #last_hs_31 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~22 ~19 ~2 air
execute if score #last_hs_31 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~22 ~19 ~4 air
execute if score #last_hs_31 kbt.settings matches 0 run fill ~16 ~22 ~ ~16 ~23 ~ air
execute if score #last_hs_31 kbt.settings matches 0 positioned ~22 ~19 ~3 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_31 kbt.settings matches 0 positioned ~21 ~19 ~6 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_31 kbt.settings matches 1 positioned ~24 ~19 ~5 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_31 kbt.settings matches 1 positioned ~23 ~19 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_31 kbt.settings matches 3 run fill ~16 ~22 ~ ~16 ~23 ~ air
execute if score #last_hs_31 kbt.settings matches 4 if score #run_floor kbt.settings matches 2 run setblock ~22 ~19 ~5 air
execute if score #last_hs_31 kbt.settings matches 4 positioned ~25 ~19 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_31 kbt.settings matches 4 positioned ~22 ~19 ~5 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_40 kbt.settings matches 0 run setblock ~21 ~19 ~9 air
execute if score #last_hs_40 kbt.settings matches 0 run fill ~18 ~21 ~9 ~18 ~22 ~9 air
execute if score #last_hs_40 kbt.settings matches 0 positioned ~24 ~19 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_40 kbt.settings matches 0 positioned ~21 ~19 ~9 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_40 kbt.settings matches 1 run data merge block ~26 ~19 ~9 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_40 kbt.settings matches 1 run fill ~21 ~22 ~11 ~21 ~23 ~11 air
execute if score #last_hs_40 kbt.settings matches 1 positioned ~25 ~19 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_40 kbt.settings matches 1 positioned ~23 ~19 ~11 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_40 kbt.settings matches 1 positioned ~22 ~19 ~13 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_40 kbt.settings matches 1 positioned ~26 ~19 ~9 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_40 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~23 ~21 ~13 air
execute if score #last_hs_40 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~25 ~21 ~12 air
execute if score #last_hs_40 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~25 ~21 ~13 air
execute if score #last_hs_40 kbt.settings matches 2 run fill ~18 ~21 ~9 ~18 ~22 ~9 air
execute if score #last_hs_40 kbt.settings matches 2 positioned ~24 ~19 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_40 kbt.settings matches 3 run fill ~18 ~21 ~9 ~18 ~22 ~9 air
execute if score #last_hs_40 kbt.settings matches 3 positioned ~24 ~19 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_32 kbt.settings matches 0 run fill ~17 ~18 ~25 ~17 ~19 ~25 air
execute if score #last_hs_32 kbt.settings matches 1 run fill ~17 ~18 ~17 ~17 ~19 ~17 air
execute if score #last_hs_32 kbt.settings matches 2 run fill ~17 ~18 ~25 ~17 ~19 ~25 air
execute if score #last_hs_32 kbt.settings matches 3..4 run fill ~20 ~18 ~31 ~20 ~19 ~31 air
execute if score #last_hs_33 kbt.settings matches 0 positioned ~23 ~19 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_33 kbt.settings matches 2 run fill ~16 ~21 ~39 ~16 ~22 ~39 air
execute if score #last_hs_33 kbt.settings matches 2 positioned ~23 ~19 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_33 kbt.settings matches 3 run data merge block ~28 ~19 ~34 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_33 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~26 ~19 ~33 air
execute if score #last_hs_33 kbt.settings matches 3 run fill ~16 ~22 ~32 ~16 ~23 ~32 air
execute if score #last_hs_33 kbt.settings matches 3 positioned ~26 ~19 ~36 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_33 kbt.settings matches 3 positioned ~26 ~19 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_33 kbt.settings matches 3 positioned ~28 ~19 ~34 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_33 kbt.settings matches 4 if score #run_floor kbt.settings matches 2 run setblock ~21 ~19 ~34 air
execute if score #last_hs_33 kbt.settings matches 4 positioned ~22 ~19 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_41 kbt.settings matches 0 run setblock ~27 ~19 ~46 air
execute if score #last_hs_41 kbt.settings matches 0 run fill ~18 ~22 ~43 ~18 ~23 ~43 air
execute if score #last_hs_41 kbt.settings matches 0 positioned ~27 ~19 ~46 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_41 kbt.settings matches 0 positioned ~22 ~19 ~43 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_41 kbt.settings matches 1 run fill ~18 ~22 ~43 ~18 ~23 ~43 air
execute if score #last_hs_41 kbt.settings matches 1 positioned ~23 ~19 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_41 kbt.settings matches 1 positioned ~22 ~19 ~46 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_41 kbt.settings matches 2 run fill ~20 ~20 ~42 ~20 ~21 ~42 air
execute if score #last_hs_41 kbt.settings matches 2 positioned ~23 ~19 ~45 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_41 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~24 ~20 ~40 air
execute if score #last_hs_41 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~25 ~20 ~41 air
execute if score #last_hs_41 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~26 ~21 ~40 air
execute if score #last_hs_41 kbt.settings matches 3 run fill ~18 ~22 ~43 ~18 ~23 ~43 air
execute if score #last_hs_41 kbt.settings matches 3 positioned ~25 ~19 ~41 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_10 kbt.settings matches 0 run setblock ~8 ~13 ~1 air
execute if score #last_hs_10 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~13 ~3 air
execute if score #last_hs_10 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~13 ~5 air
execute if score #last_hs_10 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~13 ~3 air
execute if score #last_hs_10 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~13 ~4 air
execute if score #last_hs_10 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~13 ~5 air
execute if score #last_hs_10 kbt.settings matches 0 run fill ~ ~15 ~2 ~ ~16 ~2 air
execute if score #last_hs_10 kbt.settings matches 0 positioned ~7 ~13 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_10 kbt.settings matches 0 positioned ~8 ~13 ~1 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_10 kbt.settings matches 1 run fill ~ ~15 ~4 ~ ~16 ~4 air
execute if score #last_hs_10 kbt.settings matches 2 positioned ~5 ~13 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_10 kbt.settings matches 2 positioned ~6 ~13 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_10 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~7 ~13 ~2 air
execute if score #last_hs_10 kbt.settings matches 3 positioned ~4 ~13 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_10 kbt.settings matches 3 positioned ~7 ~13 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_11 kbt.settings matches 0 run data merge block ~3 ~13 ~14 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_11 kbt.settings matches 0 run fill ~1 ~12 ~9 ~1 ~13 ~9 air
execute if score #last_hs_11 kbt.settings matches 0 positioned ~4 ~13 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_11 kbt.settings matches 0 positioned ~6 ~13 ~12 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_11 kbt.settings matches 0 positioned ~7 ~13 ~10 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_11 kbt.settings matches 0 positioned ~3 ~13 ~14 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_11 kbt.settings matches 1 run setblock ~8 ~13 ~14 air
execute if score #last_hs_11 kbt.settings matches 1 run fill ~ ~12 ~13 ~ ~13 ~13 air
execute if score #last_hs_11 kbt.settings matches 1 positioned ~5 ~13 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_11 kbt.settings matches 1 positioned ~8 ~13 ~14 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_11 kbt.settings matches 2 run fill ~ ~14 ~12 ~ ~15 ~12 air
execute if score #last_hs_11 kbt.settings matches 2 positioned ~5 ~13 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_11 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~4 ~15 ~10 air
execute if score #last_hs_11 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~4 ~15 ~11 air
execute if score #last_hs_11 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~6 ~15 ~10 air
execute if score #last_hs_11 kbt.settings matches 3 run fill ~ ~13 ~10 ~ ~14 ~10 air
execute if score #last_hs_11 kbt.settings matches 3 positioned ~5 ~13 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_12 kbt.settings matches 0..1 run fill ~1 ~12 ~20 ~1 ~13 ~20 air
execute if score #last_hs_12 kbt.settings matches 2 run fill ~ ~14 ~21 ~ ~15 ~21 air
execute if score #last_hs_12 kbt.settings matches 3..4 run fill ~1 ~12 ~20 ~1 ~13 ~20 air
execute if score #last_hs_13 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~13 ~37 air
execute if score #last_hs_13 kbt.settings matches 0 positioned ~7 ~13 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_13 kbt.settings matches 1 run data merge block ~1 ~13 ~37 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_13 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~3 ~13 ~38 air
execute if score #last_hs_13 kbt.settings matches 1 run fill ~ ~15 ~36 ~ ~16 ~36 air
execute if score #last_hs_13 kbt.settings matches 1 positioned ~3 ~13 ~35 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_13 kbt.settings matches 1 positioned ~3 ~13 ~38 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_13 kbt.settings matches 1 positioned ~1 ~13 ~37 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_13 kbt.settings matches 2 run fill ~ ~15 ~34 ~ ~16 ~34 air
execute if score #last_hs_13 kbt.settings matches 2 positioned ~6 ~13 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_13 kbt.settings matches 3 positioned ~6 ~13 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_14 kbt.settings matches 0 run setblock ~2 ~13 ~41 air
execute if score #last_hs_14 kbt.settings matches 0 run fill ~ ~12 ~45 ~ ~13 ~45 air
execute if score #last_hs_14 kbt.settings matches 0 positioned ~2 ~13 ~41 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_14 kbt.settings matches 0 positioned ~7 ~13 ~44 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_14 kbt.settings matches 1 run fill ~ ~13 ~42 ~ ~14 ~42 air
execute if score #last_hs_14 kbt.settings matches 1 positioned ~6 ~13 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_14 kbt.settings matches 1 positioned ~7 ~13 ~41 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_14 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~3 ~15 ~47 air
execute if score #last_hs_14 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~4 ~14 ~46 air
execute if score #last_hs_14 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~5 ~14 ~47 air
execute if score #last_hs_14 kbt.settings matches 2 run fill ~ ~14 ~44 ~ ~15 ~44 air
execute if score #last_hs_14 kbt.settings matches 2 positioned ~4 ~13 ~46 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_14 kbt.settings matches 3 run fill ~1 ~12 ~41 ~1 ~13 ~41 air
execute if score #last_hs_14 kbt.settings matches 3 positioned ~6 ~13 ~42 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_38 kbt.settings matches 0 run fill ~18 ~16 ~3 ~18 ~17 ~3 air
execute if score #last_hs_38 kbt.settings matches 0 positioned ~23 ~13 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_38 kbt.settings matches 0 positioned ~22 ~13 ~6 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_38 kbt.settings matches 1 run fill ~20 ~14 ~2 ~20 ~15 ~2 air
execute if score #last_hs_38 kbt.settings matches 1 positioned ~23 ~13 ~5 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_38 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~24 ~14 ~ netherrack
execute if score #last_hs_38 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~25 ~14 ~1 air
execute if score #last_hs_38 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~26 ~15 ~ netherrack
execute if score #last_hs_38 kbt.settings matches 2 run fill ~18 ~16 ~3 ~18 ~17 ~3 air
execute if score #last_hs_38 kbt.settings matches 2 positioned ~25 ~13 ~1 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_38 kbt.settings matches 3 run setblock ~27 ~13 ~6 air
execute if score #last_hs_38 kbt.settings matches 3 run fill ~18 ~16 ~3 ~18 ~17 ~3 air
execute if score #last_hs_38 kbt.settings matches 3 positioned ~27 ~13 ~6 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_38 kbt.settings matches 3 positioned ~22 ~13 ~3 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_28 kbt.settings matches 0 run data merge block ~28 ~13 ~10 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_28 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~26 ~13 ~9 air
execute if score #last_hs_28 kbt.settings matches 0 run fill ~16 ~16 ~8 ~16 ~17 ~8 air
execute if score #last_hs_28 kbt.settings matches 0 positioned ~26 ~13 ~12 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_28 kbt.settings matches 0 positioned ~26 ~13 ~9 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_28 kbt.settings matches 0 positioned ~28 ~13 ~10 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_28 kbt.settings matches 1 positioned ~23 ~13 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_28 kbt.settings matches 2 run fill ~16 ~15 ~15 ~16 ~16 ~15 air
execute if score #last_hs_28 kbt.settings matches 2 positioned ~23 ~13 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_28 kbt.settings matches 4 if score #run_floor kbt.settings matches 2 run setblock ~21 ~13 ~10 air
execute if score #last_hs_28 kbt.settings matches 4 positioned ~22 ~13 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_29 kbt.settings matches 0 run fill ~17 ~12 ~17 ~17 ~13 ~17 air
execute if score #last_hs_29 kbt.settings matches 1..2 run fill ~17 ~12 ~25 ~17 ~13 ~25 air
execute if score #last_hs_29 kbt.settings matches 3..4 run fill ~20 ~12 ~31 ~20 ~13 ~31 air
execute if score #last_hs_39 kbt.settings matches 0 run data merge block ~26 ~13 ~33 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_39 kbt.settings matches 0 run fill ~21 ~16 ~35 ~21 ~17 ~35 air
execute if score #last_hs_39 kbt.settings matches 0 positioned ~25 ~13 ~37 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_39 kbt.settings matches 0 positioned ~23 ~13 ~35 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_39 kbt.settings matches 0 positioned ~22 ~13 ~37 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_39 kbt.settings matches 0 positioned ~26 ~13 ~33 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_39 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~23 ~15 ~37 air
execute if score #last_hs_39 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~25 ~15 ~36 air
execute if score #last_hs_39 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~25 ~15 ~37 air
execute if score #last_hs_39 kbt.settings matches 1 run fill ~18 ~15 ~33 ~18 ~16 ~33 air
execute if score #last_hs_39 kbt.settings matches 1 positioned ~24 ~13 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_39 kbt.settings matches 2 run fill ~18 ~15 ~33 ~18 ~16 ~33 air
execute if score #last_hs_39 kbt.settings matches 2 positioned ~24 ~13 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_39 kbt.settings matches 3 run setblock ~21 ~13 ~33 air
execute if score #last_hs_39 kbt.settings matches 3 run fill ~18 ~15 ~33 ~18 ~16 ~33 air
execute if score #last_hs_39 kbt.settings matches 3 positioned ~24 ~13 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_39 kbt.settings matches 3 positioned ~21 ~13 ~33 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_30 kbt.settings matches 1 run fill ~16 ~16 ~40 ~16 ~17 ~40 air
execute if score #last_hs_30 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~22 ~13 ~45 air
execute if score #last_hs_30 kbt.settings matches 2 positioned ~25 ~13 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_30 kbt.settings matches 2 positioned ~22 ~13 ~45 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_30 kbt.settings matches 3 run setblock ~21 ~13 ~46 air
execute if score #last_hs_30 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~13 ~42 air
execute if score #last_hs_30 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~13 ~43 air
execute if score #last_hs_30 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~13 ~44 air
execute if score #last_hs_30 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~22 ~13 ~42 air
execute if score #last_hs_30 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~22 ~13 ~44 air
execute if score #last_hs_30 kbt.settings matches 3 run fill ~16 ~16 ~40 ~16 ~17 ~40 air
execute if score #last_hs_30 kbt.settings matches 3 positioned ~22 ~13 ~43 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_30 kbt.settings matches 3 positioned ~21 ~13 ~46 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_30 kbt.settings matches 4 positioned ~24 ~13 ~45 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_30 kbt.settings matches 4 positioned ~23 ~13 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_5 kbt.settings matches 0 run fill ~1 ~6 ~1 ~1 ~7 ~1 air
execute if score #last_hs_5 kbt.settings matches 0 positioned ~6 ~7 ~2 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_5 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~3 ~9 ~7 air
execute if score #last_hs_5 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~4 ~8 ~6 air
execute if score #last_hs_5 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~5 ~8 ~7 air
execute if score #last_hs_5 kbt.settings matches 1 run fill ~ ~8 ~4 ~ ~9 ~4 air
execute if score #last_hs_5 kbt.settings matches 1 positioned ~4 ~7 ~6 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_5 kbt.settings matches 2 run fill ~ ~7 ~2 ~ ~8 ~2 air
execute if score #last_hs_5 kbt.settings matches 2 positioned ~6 ~7 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_5 kbt.settings matches 2 positioned ~7 ~7 ~1 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_5 kbt.settings matches 3 run setblock ~2 ~7 ~1 air
execute if score #last_hs_5 kbt.settings matches 3 run fill ~ ~6 ~5 ~ ~7 ~5 air
execute if score #last_hs_5 kbt.settings matches 3 positioned ~2 ~7 ~1 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_5 kbt.settings matches 3 positioned ~7 ~7 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_6 kbt.settings matches 1 positioned ~6 ~7 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_6 kbt.settings matches 2 run data merge block ~1 ~7 ~13 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_6 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~3 ~7 ~14 air
execute if score #last_hs_6 kbt.settings matches 2 run fill ~ ~9 ~12 ~ ~10 ~12 air
execute if score #last_hs_6 kbt.settings matches 2 positioned ~3 ~7 ~11 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_6 kbt.settings matches 2 positioned ~3 ~7 ~14 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_6 kbt.settings matches 2 positioned ~1 ~7 ~13 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_6 kbt.settings matches 3 run fill ~ ~9 ~10 ~ ~10 ~10 air
execute if score #last_hs_6 kbt.settings matches 3 positioned ~6 ~7 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_6 kbt.settings matches 4 if score #run_floor kbt.settings matches 2 run setblock ~8 ~7 ~13 air
execute if score #last_hs_6 kbt.settings matches 4 positioned ~7 ~7 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_7 kbt.settings matches 0..3 run fill ~ ~7 ~23 ~ ~8 ~23 air
execute if score #last_hs_7 kbt.settings matches 4 run fill ~1 ~7 ~22 ~1 ~8 ~22 air
execute if score #last_hs_8 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~4 ~9 ~34 air
execute if score #last_hs_8 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~4 ~9 ~35 air
execute if score #last_hs_8 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~6 ~9 ~34 air
execute if score #last_hs_8 kbt.settings matches 0 run fill ~ ~7 ~34 ~ ~8 ~34 air
execute if score #last_hs_8 kbt.settings matches 0 positioned ~5 ~7 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_8 kbt.settings matches 1 run fill ~ ~8 ~36 ~ ~9 ~36 air
execute if score #last_hs_8 kbt.settings matches 1 positioned ~5 ~7 ~37 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_8 kbt.settings matches 2 run setblock ~8 ~7 ~38 air
execute if score #last_hs_8 kbt.settings matches 2 run fill ~ ~6 ~37 ~ ~7 ~37 air
execute if score #last_hs_8 kbt.settings matches 2 positioned ~5 ~7 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_8 kbt.settings matches 2 positioned ~8 ~7 ~38 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_8 kbt.settings matches 3 run data merge block ~3 ~7 ~38 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_8 kbt.settings matches 3 run fill ~1 ~6 ~33 ~1 ~7 ~33 air
execute if score #last_hs_8 kbt.settings matches 3 positioned ~4 ~7 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_8 kbt.settings matches 3 positioned ~6 ~7 ~36 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_8 kbt.settings matches 3 positioned ~7 ~7 ~34 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_8 kbt.settings matches 3 positioned ~3 ~7 ~38 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_9 kbt.settings matches 0 run setblock ~8 ~7 ~41 air
execute if score #last_hs_9 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~7 ~43 air
execute if score #last_hs_9 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~7 ~45 air
execute if score #last_hs_9 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~7 ~43 air
execute if score #last_hs_9 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~7 ~44 air
execute if score #last_hs_9 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~7 ~45 air
execute if score #last_hs_9 kbt.settings matches 0 run fill ~ ~9 ~42 ~ ~10 ~42 air
execute if score #last_hs_9 kbt.settings matches 0 positioned ~7 ~7 ~44 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_9 kbt.settings matches 0 positioned ~8 ~7 ~41 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_9 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~7 ~7 ~42 air
execute if score #last_hs_9 kbt.settings matches 1 positioned ~4 ~7 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_9 kbt.settings matches 1 positioned ~7 ~7 ~42 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_9 kbt.settings matches 2 run fill ~ ~9 ~44 ~ ~10 ~44 air
execute if score #last_hs_9 kbt.settings matches 3 positioned ~5 ~7 ~42 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_9 kbt.settings matches 3 positioned ~6 ~7 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_25 kbt.settings matches 0 run fill ~16 ~10 ~ ~16 ~11 ~ air
execute if score #last_hs_25 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~22 ~7 ~5 air
execute if score #last_hs_25 kbt.settings matches 1 positioned ~25 ~7 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_25 kbt.settings matches 1 positioned ~22 ~7 ~5 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_25 kbt.settings matches 2 run setblock ~21 ~7 ~6 air
execute if score #last_hs_25 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~21 ~7 ~2 air
execute if score #last_hs_25 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~21 ~7 ~3 air
execute if score #last_hs_25 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~21 ~7 ~4 air
execute if score #last_hs_25 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~22 ~7 ~2 air
execute if score #last_hs_25 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~22 ~7 ~4 air
execute if score #last_hs_25 kbt.settings matches 2 run fill ~16 ~10 ~ ~16 ~11 ~ air
execute if score #last_hs_25 kbt.settings matches 2 positioned ~22 ~7 ~3 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_25 kbt.settings matches 2 positioned ~21 ~7 ~6 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_25 kbt.settings matches 4 positioned ~24 ~7 ~5 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_25 kbt.settings matches 4 positioned ~23 ~7 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_36 kbt.settings matches 0 run setblock ~21 ~7 ~9 air
execute if score #last_hs_36 kbt.settings matches 0 run fill ~18 ~9 ~9 ~18 ~10 ~9 air
execute if score #last_hs_36 kbt.settings matches 0 positioned ~24 ~7 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_36 kbt.settings matches 0 positioned ~21 ~7 ~9 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_36 kbt.settings matches 1 run fill ~18 ~9 ~9 ~18 ~10 ~9 air
execute if score #last_hs_36 kbt.settings matches 1 positioned ~24 ~7 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_36 kbt.settings matches 2 run data merge block ~26 ~7 ~9 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_36 kbt.settings matches 2 run fill ~21 ~10 ~11 ~21 ~11 ~11 air
execute if score #last_hs_36 kbt.settings matches 2 positioned ~25 ~7 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_36 kbt.settings matches 2 positioned ~23 ~7 ~11 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_36 kbt.settings matches 2 positioned ~22 ~7 ~13 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_36 kbt.settings matches 2 positioned ~26 ~7 ~9 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_36 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~23 ~9 ~13 air
execute if score #last_hs_36 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~25 ~9 ~12 air
execute if score #last_hs_36 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~25 ~9 ~13 air
execute if score #last_hs_36 kbt.settings matches 3 run fill ~18 ~9 ~9 ~18 ~10 ~9 air
execute if score #last_hs_36 kbt.settings matches 3 positioned ~24 ~7 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_26 kbt.settings matches 0 run fill ~17 ~6 ~25 ~17 ~7 ~25 air
execute if score #last_hs_26 kbt.settings matches 1 run fill ~17 ~6 ~17 ~17 ~7 ~17 air
execute if score #last_hs_26 kbt.settings matches 2..3 run fill ~20 ~6 ~31 ~20 ~7 ~31 air
execute if score #last_hs_26 kbt.settings matches 4 run fill ~17 ~6 ~25 ~17 ~7 ~25 air
execute if score #last_hs_27 kbt.settings matches 0 positioned ~23 ~7 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_27 kbt.settings matches 2 run data merge block ~28 ~7 ~34 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_27 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~26 ~7 ~33 air
execute if score #last_hs_27 kbt.settings matches 2 run fill ~16 ~10 ~32 ~16 ~11 ~32 air
execute if score #last_hs_27 kbt.settings matches 2 positioned ~26 ~7 ~36 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_27 kbt.settings matches 2 positioned ~26 ~7 ~33 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_27 kbt.settings matches 2 positioned ~28 ~7 ~34 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_27 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~7 ~34 air
execute if score #last_hs_27 kbt.settings matches 3 positioned ~22 ~7 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_27 kbt.settings matches 4 run fill ~16 ~9 ~39 ~16 ~10 ~39 air
execute if score #last_hs_27 kbt.settings matches 4 positioned ~23 ~7 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_37 kbt.settings matches 0 run fill ~20 ~8 ~42 ~20 ~9 ~42 air
execute if score #last_hs_37 kbt.settings matches 0 positioned ~23 ~7 ~45 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_37 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~24 ~8 ~40 air
execute if score #last_hs_37 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~25 ~8 ~41 air
execute if score #last_hs_37 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~26 ~9 ~40 air
execute if score #last_hs_37 kbt.settings matches 1 run fill ~18 ~10 ~43 ~18 ~11 ~43 air
execute if score #last_hs_37 kbt.settings matches 1 positioned ~25 ~7 ~41 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_37 kbt.settings matches 2 run setblock ~27 ~7 ~46 air
execute if score #last_hs_37 kbt.settings matches 2 run fill ~18 ~10 ~43 ~18 ~11 ~43 air
execute if score #last_hs_37 kbt.settings matches 2 positioned ~27 ~7 ~46 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_37 kbt.settings matches 2 positioned ~22 ~7 ~43 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_37 kbt.settings matches 3 run fill ~18 ~10 ~43 ~18 ~11 ~43 air
execute if score #last_hs_37 kbt.settings matches 3 positioned ~23 ~7 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_37 kbt.settings matches 3 positioned ~22 ~7 ~46 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_0 kbt.settings matches 0 run setblock ~8 ~1 ~1 air
execute if score #last_hs_0 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~1 ~3 air
execute if score #last_hs_0 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~7 ~1 ~5 air
execute if score #last_hs_0 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~3 air
execute if score #last_hs_0 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~4 air
execute if score #last_hs_0 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~5 air
execute if score #last_hs_0 kbt.settings matches 0 run fill ~ ~3 ~2 ~ ~4 ~2 air
execute if score #last_hs_0 kbt.settings matches 0 positioned ~7 ~1 ~4 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_0 kbt.settings matches 0 positioned ~8 ~1 ~1 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_0 kbt.settings matches 1 run fill ~ ~3 ~4 ~ ~4 ~4 air
execute if score #last_hs_0 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~7 ~1 ~2 air
execute if score #last_hs_0 kbt.settings matches 3 positioned ~4 ~1 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_0 kbt.settings matches 3 positioned ~7 ~1 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_0 kbt.settings matches 4 positioned ~5 ~1 ~2 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_0 kbt.settings matches 4 positioned ~6 ~1 ~3 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_1 kbt.settings matches 0 run data merge block ~3 ~1 ~14 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_1 kbt.settings matches 0 run fill ~1 ~ ~9 ~1 ~1 ~9 air
execute if score #last_hs_1 kbt.settings matches 0 positioned ~4 ~1 ~10 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_1 kbt.settings matches 0 positioned ~6 ~1 ~12 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_1 kbt.settings matches 0 positioned ~7 ~1 ~10 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_1 kbt.settings matches 0 positioned ~3 ~1 ~14 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_1 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~4 ~3 ~10 air
execute if score #last_hs_1 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~4 ~3 ~11 air
execute if score #last_hs_1 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~6 ~3 ~10 air
execute if score #last_hs_1 kbt.settings matches 1 run fill ~ ~1 ~10 ~ ~2 ~10 air
execute if score #last_hs_1 kbt.settings matches 1 positioned ~5 ~1 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_1 kbt.settings matches 2 run fill ~ ~2 ~12 ~ ~3 ~12 air
execute if score #last_hs_1 kbt.settings matches 2 positioned ~5 ~1 ~13 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_1 kbt.settings matches 3 run setblock ~8 ~1 ~14 air
execute if score #last_hs_1 kbt.settings matches 3 run fill ~ ~ ~13 ~ ~1 ~13 air
execute if score #last_hs_1 kbt.settings matches 3 positioned ~5 ~1 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_1 kbt.settings matches 3 positioned ~8 ~1 ~14 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_2 kbt.settings matches 0 run fill ~3 ~2 ~26 ~3 ~3 ~26 air
execute if score #last_hs_2 kbt.settings matches 1 run fill ~9 ~ ~16 ~9 ~1 ~16 air
execute if score #last_hs_2 kbt.settings matches 2 run fill ~1 ~4 ~16 ~1 ~5 ~16 air
execute if score #last_hs_2 kbt.settings matches 3 run fill ~ ~2 ~21 ~ ~3 ~21 air
execute if score #last_hs_2 kbt.settings matches 4 run fill ~1 ~2 ~17 ~1 ~3 ~17 air
execute if score #last_hs_3 kbt.settings matches 0 positioned ~6 ~1 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_3 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~8 ~1 ~37 air
execute if score #last_hs_3 kbt.settings matches 1 positioned ~7 ~1 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_3 kbt.settings matches 2 run data merge block ~1 ~1 ~37 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_3 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~3 ~1 ~38 air
execute if score #last_hs_3 kbt.settings matches 2 run fill ~ ~3 ~36 ~ ~4 ~36 air
execute if score #last_hs_3 kbt.settings matches 2 positioned ~3 ~1 ~35 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_3 kbt.settings matches 2 positioned ~3 ~1 ~38 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_3 kbt.settings matches 2 positioned ~1 ~1 ~37 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_3 kbt.settings matches 4 run fill ~ ~3 ~34 ~ ~4 ~34 air
execute if score #last_hs_3 kbt.settings matches 4 positioned ~6 ~1 ~35 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_4 kbt.settings matches 0 run setblock ~2 ~1 ~41 air
execute if score #last_hs_4 kbt.settings matches 0 run fill ~ ~ ~45 ~ ~1 ~45 air
execute if score #last_hs_4 kbt.settings matches 0 positioned ~2 ~1 ~41 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_4 kbt.settings matches 0 positioned ~7 ~1 ~44 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_4 kbt.settings matches 1 run fill ~1 ~ ~41 ~1 ~1 ~41 air
execute if score #last_hs_4 kbt.settings matches 1 positioned ~6 ~1 ~42 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_4 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~3 ~3 ~47 netherrack
execute if score #last_hs_4 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~4 ~2 ~46 air
execute if score #last_hs_4 kbt.settings matches 2 if score #run_floor kbt.settings matches 2 run setblock ~5 ~2 ~47 netherrack
execute if score #last_hs_4 kbt.settings matches 2 run fill ~ ~2 ~44 ~ ~3 ~44 air
execute if score #last_hs_4 kbt.settings matches 2 positioned ~4 ~1 ~46 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_4 kbt.settings matches 3 run fill ~ ~1 ~42 ~ ~2 ~42 air
execute if score #last_hs_4 kbt.settings matches 3 positioned ~6 ~1 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_4 kbt.settings matches 3 positioned ~7 ~1 ~41 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_22 kbt.settings matches 0 run fill ~19 ~ ~26 ~19 ~1 ~26 air
execute if score #last_hs_22 kbt.settings matches 1 run fill ~20 ~ ~31 ~20 ~1 ~31 air
execute if score #last_hs_22 kbt.settings matches 2 run fill ~17 ~ ~17 ~17 ~1 ~17 air
execute if score #last_hs_22 kbt.settings matches 3..4 run fill ~17 ~ ~25 ~17 ~1 ~25 air
execute if score #last_hs_34 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~24 ~2 ~ netherrack
execute if score #last_hs_34 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~25 ~2 ~1 air
execute if score #last_hs_34 kbt.settings matches 0 if score #run_floor kbt.settings matches 2 run setblock ~26 ~3 ~ netherrack
execute if score #last_hs_34 kbt.settings matches 0 run fill ~18 ~4 ~3 ~18 ~5 ~3 air
execute if score #last_hs_34 kbt.settings matches 0 positioned ~25 ~1 ~1 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_34 kbt.settings matches 1 run fill ~20 ~2 ~2 ~20 ~3 ~2 air
execute if score #last_hs_34 kbt.settings matches 1 positioned ~23 ~1 ~5 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_34 kbt.settings matches 2 run fill ~18 ~4 ~3 ~18 ~5 ~3 air
execute if score #last_hs_34 kbt.settings matches 2 positioned ~23 ~1 ~4 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_34 kbt.settings matches 2 positioned ~22 ~1 ~6 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_34 kbt.settings matches 3 run setblock ~27 ~1 ~6 air
execute if score #last_hs_34 kbt.settings matches 3 run fill ~18 ~4 ~3 ~18 ~5 ~3 air
execute if score #last_hs_34 kbt.settings matches 3 positioned ~27 ~1 ~6 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_34 kbt.settings matches 3 positioned ~22 ~1 ~3 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_23 kbt.settings matches 0 positioned ~23 ~1 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_23 kbt.settings matches 1 run data merge block ~28 ~1 ~10 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_23 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~26 ~1 ~9 air
execute if score #last_hs_23 kbt.settings matches 1 run fill ~16 ~4 ~8 ~16 ~5 ~8 air
execute if score #last_hs_23 kbt.settings matches 1 positioned ~26 ~1 ~12 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_23 kbt.settings matches 1 positioned ~26 ~1 ~9 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_23 kbt.settings matches 1 positioned ~28 ~1 ~10 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_23 kbt.settings matches 2 run fill ~16 ~3 ~15 ~16 ~4 ~15 air
execute if score #last_hs_23 kbt.settings matches 2 positioned ~23 ~1 ~12 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_23 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~1 ~10 air
execute if score #last_hs_23 kbt.settings matches 3 positioned ~22 ~1 ~11 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_35 kbt.settings matches 0 run setblock ~21 ~1 ~33 air
execute if score #last_hs_35 kbt.settings matches 0 run fill ~18 ~3 ~33 ~18 ~4 ~33 air
execute if score #last_hs_35 kbt.settings matches 0 positioned ~24 ~1 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_35 kbt.settings matches 0 positioned ~21 ~1 ~33 run function bastionbuilder:internal/place/blocks/gold
execute if score #last_hs_35 kbt.settings matches 1 run data merge block ~26 ~1 ~33 {Items:[],LootTable:"minecraft:chests/bastion_hoglin_stable"}
execute if score #last_hs_35 kbt.settings matches 1 run fill ~21 ~4 ~35 ~21 ~5 ~35 air
execute if score #last_hs_35 kbt.settings matches 1 positioned ~25 ~1 ~37 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_35 kbt.settings matches 1 positioned ~23 ~1 ~35 run function bastionbuilder:internal/place/mobs/piglin_melee
execute if score #last_hs_35 kbt.settings matches 1 positioned ~22 ~1 ~37 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_35 kbt.settings matches 1 positioned ~26 ~1 ~33 run function bastionbuilder:internal/utils/chest_loot/mark_chest
execute if score #last_hs_35 kbt.settings matches 2 run fill ~18 ~3 ~33 ~18 ~4 ~33 air
execute if score #last_hs_35 kbt.settings matches 2 positioned ~24 ~1 ~34 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_35 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~23 ~3 ~37 air
execute if score #last_hs_35 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~25 ~3 ~36 air
execute if score #last_hs_35 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~25 ~3 ~37 air
execute if score #last_hs_35 kbt.settings matches 3 run fill ~18 ~3 ~33 ~18 ~4 ~33 air
execute if score #last_hs_35 kbt.settings matches 3 positioned ~24 ~1 ~36 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_24 kbt.settings matches 0 run fill ~16 ~4 ~40 ~16 ~5 ~40 air
execute if score #last_hs_24 kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run setblock ~22 ~1 ~45 air
execute if score #last_hs_24 kbt.settings matches 1 positioned ~25 ~1 ~43 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_24 kbt.settings matches 1 positioned ~22 ~1 ~45 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_24 kbt.settings matches 2 positioned ~24 ~1 ~45 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_24 kbt.settings matches 2 positioned ~23 ~1 ~44 run function bastionbuilder:internal/place/mobs/piglin
execute if score #last_hs_24 kbt.settings matches 3 run setblock ~21 ~1 ~46 air
execute if score #last_hs_24 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~1 ~42 air
execute if score #last_hs_24 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~1 ~43 air
execute if score #last_hs_24 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~21 ~1 ~44 air
execute if score #last_hs_24 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~22 ~1 ~42 air
execute if score #last_hs_24 kbt.settings matches 3 if score #run_floor kbt.settings matches 2 run setblock ~22 ~1 ~44 air
execute if score #last_hs_24 kbt.settings matches 3 run fill ~16 ~4 ~40 ~16 ~5 ~40 air
execute if score #last_hs_24 kbt.settings matches 3 positioned ~22 ~1 ~43 run function bastionbuilder:internal/place/mobs/hoglin
execute if score #last_hs_24 kbt.settings matches 3 positioned ~21 ~1 ~46 run function bastionbuilder:internal/place/blocks/gold
scoreboard players operation #bb_ov_rng bastion.temp = #bb_hs_lower_end bastion.temp
