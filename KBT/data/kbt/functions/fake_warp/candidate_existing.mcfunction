scoreboard players set #fw_found_node kbt.settings 1
execute if score #fw_is_flat_or_drop kbt.settings matches 1 unless score @s kbt.fw_haz matches 2 run scoreboard players set #fw_card_ok kbt.settings 1
execute if score #fw_is_flat_or_drop kbt.settings matches 1 if score #fw_cur_haz kbt.settings matches 2 run scoreboard players set #fw_card_ok kbt.settings 1
execute if score @s kbt.fw_g > #fw_step_g kbt.settings if entity @s[tag=kbt.fw_open] run function kbt:fake_warp/candidate_existing_open
