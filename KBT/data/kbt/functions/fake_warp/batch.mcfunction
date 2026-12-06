scoreboard players set #fw_budget kbt.settings 28000
scoreboard players set #fw_units kbt.settings 0
scoreboard players set #fw_two kbt.settings 2
execute if score #fw_active kbt.settings matches 1 run function kbt:fake_warp/work_loop
