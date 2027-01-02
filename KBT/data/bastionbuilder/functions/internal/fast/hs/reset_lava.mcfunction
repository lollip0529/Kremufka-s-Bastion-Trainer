# A mined wall can let lava escape the original pools.
execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/clear_flow_lava
execute if score #last_hs_19 kbt.settings matches 0 positioned ~ ~19 ~40 run function bastionbuilder:internal/fast/hs/pool_0
execute if score #last_hs_31 kbt.settings matches 3 positioned ~16 ~19 ~ run function bastionbuilder:internal/fast/hs/pool_2
execute if score #last_hs_10 kbt.settings matches 1 positioned ~ ~13 ~ run function bastionbuilder:internal/fast/hs/pool_0
execute if score #last_hs_30 kbt.settings matches 1 positioned ~16 ~13 ~40 run function bastionbuilder:internal/fast/hs/pool_2
execute if score #last_hs_9 kbt.settings matches 2 positioned ~ ~7 ~40 run function bastionbuilder:internal/fast/hs/pool_0
execute if score #last_hs_25 kbt.settings matches 0 positioned ~16 ~7 ~ run function bastionbuilder:internal/fast/hs/pool_2
execute if score #last_hs_0 kbt.settings matches 1 positioned ~ ~1 ~ run function bastionbuilder:internal/fast/hs/pool_0
execute if score #last_hs_24 kbt.settings matches 0 positioned ~16 ~1 ~40 run function bastionbuilder:internal/fast/hs/pool_2
