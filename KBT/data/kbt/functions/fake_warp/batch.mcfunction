scoreboard players set #fw_budget kbt.settings 58000
execute if score #fw_active kbt.settings matches 1 if score #fw_ready kbt.settings matches 1 run function kbt:fake_warp/work_loop
