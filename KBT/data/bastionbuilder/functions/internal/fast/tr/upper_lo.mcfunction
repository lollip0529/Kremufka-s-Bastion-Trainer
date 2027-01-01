execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/upper_lo_full
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_tr_low_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/upper_lo_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/upper_lo_gild
execute if score #bb_keep_gild bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_tr_low_0 bastion.temp
