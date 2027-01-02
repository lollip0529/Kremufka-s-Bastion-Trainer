execute if score #gen_precleaned kbt.settings matches 1 if score #west_used kbt.settings matches 1 run function bastionbuilder:internal/fast/br/core_hi_flow
execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/br/core_hi_full
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~9 ~48 ~4 {Items:[],LootTable:"minecraft:chests/bastion_bridge"}
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~8 ~41 ~30 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~8 ~42 ~30 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~9 ~41 ~30 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~9 ~42 ~30 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~14 ~32 ~27 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~14 ~33 ~27 gold_block
execute if score #bb_clean_fixed kbt.settings matches 1 run setblock ~15 ~33 ~27 gold_block
scoreboard players set #bb_keep_hi bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_br_hi_start bastion.temp run scoreboard players set #bb_keep_hi bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_hi bastion.temp matches 0 run function bastionbuilder:internal/fast/br/core_hi_clean
scoreboard players operation #bb_br_hi_start bastion.temp = #bb_ov_rng bastion.temp
execute if score #bb_keep_hi bastion.temp matches 0 run function bastionbuilder:internal/fast/br/core_hi_roll
execute if score #bb_keep_hi bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_br_hi_end bastion.temp
scoreboard players operation #bb_br_hi_end bastion.temp = #bb_ov_rng bastion.temp
