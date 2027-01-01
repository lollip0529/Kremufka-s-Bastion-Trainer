execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/br/wall_base_1_full
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_br_wall_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/wall_base_1_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/br/wall_base_1_gild
execute if score #bb_keep_gild bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_br_wall_0 bastion.temp
setblock ~2 ~ ~32 structure_block{mode:"LOAD",rotation:"NONE",integrity:0.0001f,name:"bastionbuilder:fast/br/wall_base_1_ov1"}
execute positioned ~2 ~ ~32 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_br_wall_1 bastion.temp = #bb_ov_rng bastion.temp
setblock ~2 ~1 ~32 redstone_block
fill ~2 ~ ~32 ~2 ~1 ~32 blackstone
