scoreboard players set #fw_popped kbt.settings 1
scoreboard players set #fw_cur_haz kbt.settings 0
execute if score @s kbt.fw_haz matches 1..2 run scoreboard players operation #fw_cur_haz kbt.settings = @s kbt.fw_haz
execute unless score @s kbt.fw_haz matches 0..2 run function kbt:fake_warp/expand_check_haz
execute if score #fw_cur_haz kbt.settings matches 0..2 run function kbt:fake_warp/expand_go
