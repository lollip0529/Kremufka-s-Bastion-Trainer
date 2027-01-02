# Leave room for the last expansion before the vanilla 65,536-command limit.
scoreboard players set #fw_budget kbt.settings 55500
execute if score #fw_active kbt.settings matches 1 if score #fw_ready kbt.settings matches 1 run function kbt:fake_warp/work_loop
