execute if score #gen_precleaned kbt.settings matches 1 if score #west_used kbt.settings matches 1 run function bastionbuilder:internal/fast/br/core_lo_flow
execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/br/core_lo_full
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~9 ~1 ~-5 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~9 ~2 ~-5 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~9 ~3 ~-5 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~12 ~23 ~28 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~13 ~23 ~28 gold_block
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_br_lo_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/core_lo_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/core_lo_gild
execute if score #bb_keep_gild bastion.temp matches 1 unless score #bb_br_lo_dry bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_br_lo_0 bastion.temp
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 4.. run setblock ~4 ~31 ~22 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 2..3 run setblock ~5 ~31 ~22 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 6.. run setblock ~5 ~31 ~22 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 1 run setblock ~14 ~24 ~15 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 3 run setblock ~14 ~24 ~15 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 5 run setblock ~14 ~24 ~15 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_mask bastion.temp matches 7 run setblock ~14 ~24 ~15 gilded_blackstone
execute if score #bb_keep_gild bastion.temp matches 1 if score #bb_br_lo_dry bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_br_lo_1 bastion.temp
execute if score #bb_keep_gild bastion.temp matches 1 unless score #bb_br_lo_dry bastion.temp matches 1 run function bastionbuilder:internal/fast/br/core_lo_air
