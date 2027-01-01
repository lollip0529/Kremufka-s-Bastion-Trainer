# Buried stairs share these air cells across all five variants of each slot.
execute if score #run_floor kbt.settings matches 2 unless score #bb_clean_fixed kbt.settings matches 1 run setblock ~ ~ ~20 structure_block{mode:"LOAD",rotation:"NONE",posX:0,posY:0,posZ:-4,name:"bastionbuilder:fast/hs/stair_air"}
execute if score #run_floor kbt.settings matches 2 unless score #bb_clean_fixed kbt.settings matches 1 run setblock ~ ~1 ~20 redstone_block
scoreboard players set #bb_rad_4 bastion.temp 4
scoreboard players set #bb_rad_5 bastion.temp 5
execute unless score #bb_clean_fixed kbt.settings matches 1 positioned ~14 ~ ~6 run function bastionbuilder:internal/fast/hs/p/posts_stair_post_0
execute if score #bb_clean_fixed kbt.settings matches 1 positioned ~14 ~ ~6 run function bastionbuilder:internal/fast/hs/pc/posts_stair_post_0
execute unless score #bb_clean_fixed kbt.settings matches 1 positioned ~14 ~ ~38 run function bastionbuilder:internal/fast/hs/p/posts_end_post_0
execute if score #bb_clean_fixed kbt.settings matches 1 positioned ~14 ~ ~38 run function bastionbuilder:internal/fast/hs/pc/posts_end_post_0
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_15 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_0
scoreboard players operation #last_hs_15 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_16 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_0
scoreboard players operation #last_hs_16 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_17 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_0_0
scoreboard players operation #last_hs_17 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_18 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_0
scoreboard players operation #last_hs_18 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_19 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~18 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_0
scoreboard players operation #last_hs_19 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_31 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_2
scoreboard players operation #last_hs_31 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_40 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_2
scoreboard players operation #last_hs_40 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_32 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_4_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_3_3_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_3_3_2
scoreboard players operation #last_hs_32 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_33 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_2
scoreboard players operation #last_hs_33 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_41 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~18 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_2
scoreboard players operation #last_hs_41 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_10 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_0
scoreboard players operation #last_hs_10 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_11 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_0
scoreboard players operation #last_hs_11 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_12 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_4_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_3_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_2_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_2_0
scoreboard players operation #last_hs_12 kbt.settings = #bb_ch bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_lo0 bastion.temp = #last_hs_13 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_lo0 bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_0
execute if score #bb_lo0 bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_0
execute if score #bb_lo0 bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_0
execute if score #bb_lo0 bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_0
execute if score #bb_lo0 bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_0
execute if score #bb_lo0 bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_0
execute if score #bb_lo0 bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_0
execute if score #bb_lo0 bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_0
execute if score #bb_lo0 bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_0
execute if score #bb_lo0 bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_0
scoreboard players operation #last_hs_13 kbt.settings = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_14 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~12 ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_0
scoreboard players operation #last_hs_14 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_38 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_2
scoreboard players operation #last_hs_38 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_28 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_2
scoreboard players operation #last_hs_28 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_29 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_3_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_2_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_2_4_2
scoreboard players operation #last_hs_29 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_39 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_2
scoreboard players operation #last_hs_39 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_30 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~12 ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_2
scoreboard players operation #last_hs_30 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_5 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~ run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_0
scoreboard players operation #last_hs_5 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_6 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~8 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_0
scoreboard players operation #last_hs_6 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_7 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #run_floor kbt.settings matches 2 if score #bb_clean_fixed kbt.settings matches 1 if score #bb_same bastion.temp matches 0 run fill ~1 ~6 ~16 ~13 ~11 ~31 air replace minecraft:lava
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_4_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_3_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_2_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~16 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_2_0
scoreboard players operation #last_hs_7 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_8 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~32 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_0
scoreboard players operation #last_hs_8 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_9 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~6 ~40 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_0
scoreboard players operation #last_hs_9 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_25 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~7 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_2
scoreboard players operation #last_hs_25 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo1 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_36 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~15 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_2
scoreboard players operation #last_hs_36 kbt.settings = #bb_ch bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_lo1 bastion.temp = #last_hs_26 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #run_floor kbt.settings matches 2 if score #bb_clean_fixed kbt.settings matches 1 if score #bb_same bastion.temp matches 0 run fill ~16 ~6 ~16 ~28 ~11 ~31 air replace minecraft:lava
execute if score #bb_lo1 bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_1_2
execute if score #bb_lo1 bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_1_2
execute if score #bb_lo1 bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_2_2
execute if score #bb_lo1 bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_2_2
execute if score #bb_lo1 bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_4_2
execute if score #bb_lo1 bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_4_2
execute if score #bb_lo1 bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_3_2
execute if score #bb_lo1 bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_3_2
execute if score #bb_lo1 bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/p/stairs_stairs_1_0_2
execute if score #bb_lo1 bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~31 run function bastionbuilder:internal/fast/hs/pc/stairs_stairs_1_0_2
scoreboard players operation #last_hs_26 kbt.settings = #bb_lo1 bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_27 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~39 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_2
scoreboard players operation #last_hs_27 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_37 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~6 ~47 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_2
scoreboard players operation #last_hs_37 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_0 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~ run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_0
scoreboard players operation #last_hs_0 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_1 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~8 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_0
scoreboard players operation #last_hs_1 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_2 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #run_floor kbt.settings matches 2 if score #bb_clean_fixed kbt.settings matches 1 if score #bb_same bastion.temp matches 0 run fill ~ ~ ~16 ~14 ~5 ~31 air replace minecraft:lava
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_starting_stairs_3_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_starting_stairs_3_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_starting_stairs_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_starting_stairs_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_starting_stairs_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_starting_stairs_2_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_starting_stairs_4_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_starting_stairs_4_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_starting_stairs_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_starting_stairs_0_0
scoreboard players operation #last_hs_2 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_3 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~32 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_0
scoreboard players operation #last_hs_3 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_4 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~ ~ ~40 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_0
scoreboard players operation #last_hs_4 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_22 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #run_floor kbt.settings matches 2 if score #bb_clean_fixed kbt.settings matches 1 if score #bb_same bastion.temp matches 0 run fill ~15 ~ ~16 ~28 ~5 ~31 air replace minecraft:lava
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_stairs_4_mirrored_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_stairs_4_mirrored_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_stairs_3_mirrored_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_stairs_3_mirrored_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_stairs_2_mirrored_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_stairs_2_mirrored_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~31 run function bastionbuilder:internal/fast/hs/p/starting_pieces_stairs_1_mirrored_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~31 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_stairs_1_mirrored_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/p/starting_pieces_stairs_0_mirrored_0
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~15 ~ ~16 run function bastionbuilder:internal/fast/hs/pc/starting_pieces_stairs_0_mirrored_0
scoreboard players operation #last_hs_22 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_34 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/p/small_stables_outer_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~7 run function bastionbuilder:internal/fast/hs/pc/small_stables_outer_1_2
scoreboard players operation #last_hs_34 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_5 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_5 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_23 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_4_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/p/large_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~15 run function bastionbuilder:internal/fast/hs/pc/large_stables_inner_0_2
scoreboard players operation #last_hs_23 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo2 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo2 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_hs_35 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_3_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/p/small_stables_inner_0_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~39 run function bastionbuilder:internal/fast/hs/pc/small_stables_inner_0_2
scoreboard players operation #last_hs_35 kbt.settings = #bb_ch bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_lo2 bastion.temp = #last_hs_24 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_lo2 bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_3_2
execute if score #bb_lo2 bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_3_2
execute if score #bb_lo2 bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_0_2
execute if score #bb_lo2 bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_0_2
execute if score #bb_lo2 bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_2_2
execute if score #bb_lo2 bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_2_2
execute if score #bb_lo2 bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_1_2
execute if score #bb_lo2 bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_1_2
execute if score #bb_lo2 bastion.temp matches 4 if score #bb_same bastion.temp matches 0 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/p/large_stables_outer_4_2
execute if score #bb_lo2 bastion.temp matches 4 if score #bb_same bastion.temp matches 1 positioned ~29 ~ ~47 run function bastionbuilder:internal/fast/hs/pc/large_stables_outer_4_2
scoreboard players operation #last_hs_24 kbt.settings = #bb_lo2 bastion.temp
