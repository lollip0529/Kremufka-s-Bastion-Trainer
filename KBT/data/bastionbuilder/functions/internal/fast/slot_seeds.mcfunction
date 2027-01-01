# Replay only the old overlays. Identical rolls still advance both seeds.
execute if score #bb_slot_rng bastion.temp = #bb_ov_rng bastion.temp run scoreboard players set #bb_keep_slot bastion.temp 1
scoreboard players operation #bb_slot_rng bastion.temp *= #bb_lcg_a bastion.temp
scoreboard players add #bb_slot_rng bastion.temp 1013904223
execute if score #bb_slot_rng bastion.temp matches 0 run scoreboard players set #bb_slot_rng bastion.temp 13579
scoreboard players operation #bb_slot_air bastion.temp = #bb_slot_rng bastion.temp
scoreboard players operation #bb_slot_air bastion.temp *= #bb_lcg_a bastion.temp
scoreboard players add #bb_slot_air bastion.temp 1013904223
execute if score #bb_slot_air bastion.temp matches 0 run scoreboard players set #bb_slot_air bastion.temp 13579
execute if score #bb_keep_slot bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_slot_air bastion.temp
