scoreboard players set #bb_reuse_top bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_tr_hi_start bastion.temp if score #bb_decay_same bastion.temp matches 1 run scoreboard players set #bb_reuse_top bastion.temp 1
scoreboard players operation #bb_tr_hi_start bastion.temp = #bb_ov_rng bastion.temp
execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/tr/upper_hi_full
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~4 ~50 ~-27 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~5 ~50 ~-27 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~17 ~50 ~-23 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~19 ~50 ~-25 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_reuse_top bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/upper_hi_clean
execute if score #bb_reuse_top bastion.temp matches 0 run function bastionbuilder:internal/fast/tr/upper_hi_roll
execute if score #bb_reuse_top bastion.temp matches 1 run function bastionbuilder:internal/fast/tr/upper_hi_repeat
