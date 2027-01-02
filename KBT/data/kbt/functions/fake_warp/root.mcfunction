execute if score #fw_mob_kind kbt.settings matches 0..1 run function kbt:fake_warp/hazard_check_1x1
execute if score #fw_mob_kind kbt.settings matches 2 run function kbt:fake_warp/hazard_check_2x2
scoreboard players operation #fw_cur_haz kbt.settings = #fw_haz kbt.settings
scoreboard players operation #fw_lo_x kbt.settings = #fw_min_x kbt.settings
scoreboard players set #fw_lo_z kbt.settings 936
execute if score #fw_mob_kind kbt.settings matches 2 run scoreboard players add #fw_lo_x kbt.settings 1
execute if score #fw_mob_kind kbt.settings matches 2 run scoreboard players add #fw_lo_z kbt.settings 1
scoreboard players operation #fw_lo_x kbt.settings -= #fw_gx kbt.settings
scoreboard players operation #fw_hi_x kbt.settings = #fw_max_x kbt.settings
scoreboard players operation #fw_hi_x kbt.settings -= #fw_gx kbt.settings
scoreboard players set #fw_lo_y kbt.settings 129
scoreboard players operation #fw_lo_y kbt.settings -= #fw_gy kbt.settings
scoreboard players set #fw_hi_y kbt.settings 253
scoreboard players operation #fw_hi_y kbt.settings -= #fw_gy kbt.settings
scoreboard players operation #fw_lo_z kbt.settings -= #fw_gz kbt.settings
scoreboard players set #fw_hi_z kbt.settings 1063
scoreboard players operation #fw_hi_z kbt.settings -= #fw_gz kbt.settings
scoreboard players set #fw_serial kbt.settings -1
scoreboard players set #fw_parent kbt.settings -1
scoreboard players set #fw_step_g kbt.settings 0
scoreboard players set #fw_parent_cum_t kbt.settings 0
scoreboard players set #fw_cand_step_t kbt.settings 0
scoreboard players operation #fw_nx kbt.settings = #fw_sx kbt.settings
scoreboard players operation #fw_nx kbt.settings -= #fw_gx kbt.settings
scoreboard players operation #fw_ny kbt.settings = #fw_sy kbt.settings
scoreboard players operation #fw_ny kbt.settings -= #fw_gy kbt.settings
scoreboard players operation #fw_nz kbt.settings = #fw_sz kbt.settings
scoreboard players operation #fw_nz kbt.settings -= #fw_gz kbt.settings
scoreboard players set #fw_closest_id kbt.settings 0
scoreboard players set #fw_is_flat_or_drop kbt.settings 0
execute unless score #arena_pad kbt.settings matches 1..2 in minecraft:the_end run function kbt:fake_warp/candidate_accept
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_end positioned ~-1024 ~ ~ run function kbt:fake_warp/candidate_accept
execute if score #arena_pad kbt.settings matches 2 in minecraft:the_end positioned ~-512 ~ ~ run function kbt:fake_warp/candidate_accept
