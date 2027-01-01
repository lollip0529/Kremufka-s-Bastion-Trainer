execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/hs/wall_base_full
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-4 ~3 ~29 {Items:[],LootTable:"minecraft:chests/bastion_other"}
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_hs_wall_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/wall_base_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/hs/wall_base_gild
execute if score #bb_keep_gild bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_hs_wall_0 bastion.temp
setblock ~-16 ~-1 ~16 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.0001f,name:"bastionbuilder:fast/hs/wall_base_ov1"}
execute positioned ~-16 ~-1 ~16 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_hs_wall_1 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-16 ~ ~16 redstone_block
fill ~-16 ~-1 ~16 ~-16 ~ ~16 blackstone
