execute unless score #bb_clean_fixed kbt.settings matches 1 run function bastionbuilder:internal/fast/un/fixed_walls_full
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-6 ~4 ~20 {Items:[],LootTable:"minecraft:chests/bastion_other"}
execute if score #bb_clean_fixed kbt.settings matches 1 run data merge block ~-6 ~4 ~21 {Items:[],LootTable:"minecraft:chests/bastion_other"}
scoreboard players set #bb_keep_gild bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ov_rng bastion.temp = #bb_un_walls_start bastion.temp run scoreboard players set #bb_keep_gild bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/un/fixed_walls_clean
execute if score #bb_keep_gild bastion.temp matches 0 run function bastionbuilder:internal/fast/un/fixed_walls_gild
execute if score #bb_keep_gild bastion.temp matches 1 run scoreboard players operation #bb_ov_rng bastion.temp = #bb_un_walls_0 bastion.temp
setblock ~-15 ~8 ~35 structure_block{mode:"LOAD",rotation:"NONE",posX:-1,posY:-8,posZ:-17,integrity:0.0001f,name:"bastionbuilder:fast/un/fixed_walls_ov1"}
execute positioned ~-15 ~8 ~35 run function bastionbuilder:internal/fast/seed_sb
scoreboard players operation #bb_un_walls_1 bastion.temp = #bb_ov_rng bastion.temp
setblock ~-15 ~9 ~35 redstone_block
fill ~-15 ~8 ~35 ~-15 ~9 ~35 cracked_polished_blackstone_bricks
