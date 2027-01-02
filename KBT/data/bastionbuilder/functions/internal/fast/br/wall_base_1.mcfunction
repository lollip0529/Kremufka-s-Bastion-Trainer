execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/br/wall_base_1_full
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_br_wall_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/wall_base_1_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/wall_base_1_gild
execute if score #bb_keep_gild bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_br_wall_1 bastion.temp
