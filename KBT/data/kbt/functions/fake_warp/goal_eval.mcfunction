scoreboard players set #fw_haz kbt.settings 0
execute if block ~ ~-1 ~ #kbt:fake_warp/fire_blocks run scoreboard players set #fw_haz kbt.settings 1
execute if score #fw_haz kbt.settings matches 0 unless block ~ ~-1 ~ #kbt:fake_warp/non_solid run function kbt:fake_warp/hazard_any
execute if score #fw_haz kbt.settings matches 0 run function kbt:fake_warp/goal_score
