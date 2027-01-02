scoreboard players remove #fw_budget kbt.settings 7
scoreboard players add #fw_climb_steps kbt.settings 1
scoreboard players add #fw_ty kbt.settings 1
execute positioned ~ ~1 ~ run function kbt:fake_warp/goal_climb_step
