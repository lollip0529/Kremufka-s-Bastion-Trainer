tag @s remove kbt.fw_open
scoreboard players add #fw_expanded kbt.settings 1
scoreboard players add #fw_since_best kbt.settings 1
execute if score @s kbt.fw_id matches 1.. if score #fw_cur_haz kbt.settings matches 0..1 if score @s kbt.fw_h < #fw_closest_h kbt.settings run function kbt:fake_warp/update_closest
execute if score @s kbt.fw_h <= #fw_comp_range kbt.settings if score #fw_cur_haz kbt.settings matches 0..1 run function kbt:fake_warp/solve
execute if score #fw_state kbt.settings matches 2 if score #fw_mob_kind kbt.settings matches 0..1 run function kbt:fake_warp/expand_1x1
execute if score #fw_state kbt.settings matches 2 if score #fw_mob_kind kbt.settings matches 2 run function kbt:fake_warp/expand_2x2
