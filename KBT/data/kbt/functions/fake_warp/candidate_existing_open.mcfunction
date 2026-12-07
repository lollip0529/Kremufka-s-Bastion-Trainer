scoreboard players operation #fw_cost kbt.settings = #fw_step_g kbt.settings
execute if score @s kbt.fw_haz matches 1 run scoreboard players add #fw_cost kbt.settings 1310720
execute if score @s kbt.fw_haz matches 2 run scoreboard players add #fw_cost kbt.settings 4096000
execute if score @s kbt.fw_g > #fw_cost kbt.settings run function kbt:fake_warp/improve
