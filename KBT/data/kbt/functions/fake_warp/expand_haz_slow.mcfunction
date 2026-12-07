execute if score #fw_mob_kind kbt.settings matches 0..1 run function kbt:fake_warp/hazard_check_1x1
execute if score #fw_mob_kind kbt.settings matches 2 run function kbt:fake_warp/hazard_check_2x2
scoreboard players operation @s kbt.fw_haz = #fw_haz kbt.settings
scoreboard players operation #fw_cur_haz kbt.settings = #fw_haz kbt.settings
execute if score #fw_haz kbt.settings matches 1 run function kbt:fake_warp/expand_penalize_fire
execute if score #fw_haz kbt.settings matches 2 run function kbt:fake_warp/expand_handle_lava
