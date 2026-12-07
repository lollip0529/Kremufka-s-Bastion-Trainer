scoreboard players set #fw_decided kbt.settings 1
scoreboard players set #fw_comp_range kbt.settings 0
scoreboard players set #fw_goal_found kbt.settings 0
scoreboard players set #fw_best_light kbt.settings 99
scoreboard players set #fw_trials kbt.settings 0
function kbt:fake_warp/goal_trial
execute if score #fw_goal_found kbt.settings matches 0 run function kbt:fake_warp/goal_fail
