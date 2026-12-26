scoreboard players set #bb_rad_2 bastion.temp 2
scoreboard players set #bb_rad_3 bastion.temp 3
scoreboard players set #bb_rad_4 bastion.temp 4
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_6 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~2 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~2 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_1_0
scoreboard players operation #last_tr_6 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_7 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~7 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~7 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~7 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~7 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_1_0
scoreboard players operation #last_tr_7 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_8 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_1_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_1_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_0_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_0_3
scoreboard players operation #last_tr_8 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_13 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~7 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_0_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~7 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_0_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~7 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_1_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~7 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_1_3
scoreboard players operation #last_tr_13 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_20 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~2 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_1_1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_1_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~2 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_0_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_0_1
scoreboard players operation #last_tr_20 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_21 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~30 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~30 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~30 run function bastionbuilder:internal/fast/tr/p/walls_top_wall_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~30 run function bastionbuilder:internal/fast/tr/pc/walls_top_wall_0_2
scoreboard players operation #last_tr_21 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_22 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_0_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~31 ~35 run function bastionbuilder:internal/fast/tr/p/corners_top_corner_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~31 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_top_corner_1_2
scoreboard players operation #last_tr_22 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_3 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~6 ~16 ~2 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_1_1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~6 ~16 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_1_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~6 ~16 ~2 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_0_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~6 ~16 ~2 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_0_1
scoreboard players operation #last_tr_3 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_3 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_3 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #t_right_wall kbt.settings matches 1 run scoreboard players set #bb_ch bastion.temp 2
execute if score #t_right_wall kbt.settings matches 2 run scoreboard players set #bb_ch bastion.temp 1
execute if score #t_right_wall kbt.settings matches 3 run scoreboard players set #bb_ch bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_4 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_2_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_1_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_0_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~2 ~16 ~7 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_0_0
scoreboard players operation #last_tr_4 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_5 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~16 ~31 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_1_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~16 ~31 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~16 ~31 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~16 ~31 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_0_0
scoreboard players operation #last_tr_5 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_3 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_3 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #t_back_wall kbt.settings matches 1 run scoreboard players set #bb_ch bastion.temp 0
execute if score #t_back_wall kbt.settings matches 2 run scoreboard players set #bb_ch bastion.temp 2
execute if score #t_back_wall kbt.settings matches 3 run scoreboard players set #bb_ch bastion.temp 1
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_12 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_0_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_0_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_2_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_2_3
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_1_3
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~7 ~16 ~35 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_1_3
scoreboard players operation #last_tr_12 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_3 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_3 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_11 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_0_1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_0_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_1_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_1_1
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_2_1
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~30 ~16 ~2 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_2_1
scoreboard players operation #last_tr_11 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_17 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~16 ~6 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_1_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~16 ~6 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~16 ~6 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~16 ~6 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_0_2
scoreboard players operation #last_tr_17 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_3 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_3 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #t_left_wall kbt.settings matches 1 run scoreboard players set #bb_ch bastion.temp 0
execute if score #t_left_wall kbt.settings matches 2 run scoreboard players set #bb_ch bastion.temp 1
execute if score #t_left_wall kbt.settings matches 3 run scoreboard players set #bb_ch bastion.temp 2
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_18 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_0_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_1_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/p/walls_mid_wall_2_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~35 ~16 ~30 run function bastionbuilder:internal/fast/tr/pc/walls_mid_wall_2_2
scoreboard players operation #last_tr_18 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_19 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~31 ~16 ~35 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_0_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~31 ~16 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_0_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~31 ~16 ~35 run function bastionbuilder:internal/fast/tr/p/corners_middle_corner_1_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~31 ~16 ~35 run function bastionbuilder:internal/fast/tr/pc/corners_middle_corner_1_3
scoreboard players operation #last_tr_19 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_0 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~6 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_0_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~6 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_0_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~2 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_1_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_1_0
scoreboard players operation #last_tr_0 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_1 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_2_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_2_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_3_0
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_3_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_1_0
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~7 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_1_0
scoreboard players operation #last_tr_1 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_2 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~2 ~ ~35 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_1_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~2 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_1_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~6 ~ ~35 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~6 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_0_2
scoreboard players operation #last_tr_2 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_10 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_3_3
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_3_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_1_3
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_1_3
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_0_3
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_0_3
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_2_3
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~7 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_2_3
scoreboard players operation #last_tr_10 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_9 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_1_1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_1_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_2_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_2_1
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_0_1
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_0_1
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_3_1
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~30 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_3_1
scoreboard players operation #last_tr_9 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_2 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_2 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_14 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~31 ~ ~2 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_0_0
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~31 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_0_0
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~2 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_1_1
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~2 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_1_1
scoreboard players operation #last_tr_14 kbt.settings = #bb_ch bastion.temp
scoreboard players operation #bb_ch bastion.temp = #bb_lo0 bastion.temp
scoreboard players operation #bb_ch bastion.temp %= #bb_rad_4 bastion.temp
scoreboard players operation #bb_lo0 bastion.temp /= #bb_rad_4 bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_ch bastion.temp = #last_tr_15 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_0_2
execute if score #bb_ch bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_0_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_3_2
execute if score #bb_ch bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_3_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_1_2
execute if score #bb_ch bastion.temp matches 2 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_1_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/p/walls_bottom_wall_2_2
execute if score #bb_ch bastion.temp matches 3 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~30 run function bastionbuilder:internal/fast/tr/pc/walls_bottom_wall_2_2
scoreboard players operation #last_tr_15 kbt.settings = #bb_ch bastion.temp
scoreboard players set #bb_same bastion.temp 0
execute if score #bb_clean_fixed kbt.settings matches 1 if score #bb_lo0 bastion.temp = #last_tr_16 kbt.settings run scoreboard players set #bb_same bastion.temp 1
execute if score #bb_lo0 bastion.temp matches 0 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~31 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_0_1
execute if score #bb_lo0 bastion.temp matches 0 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~31 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_0_1
execute if score #bb_lo0 bastion.temp matches 1 if score #bb_same bastion.temp matches 0 positioned ~35 ~ ~35 run function bastionbuilder:internal/fast/tr/p/corners_bottom_corner_1_2
execute if score #bb_lo0 bastion.temp matches 1 if score #bb_same bastion.temp matches 1 positioned ~35 ~ ~35 run function bastionbuilder:internal/fast/tr/pc/corners_bottom_corner_1_2
scoreboard players operation #last_tr_16 kbt.settings = #bb_lo0 bastion.temp
